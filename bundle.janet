# This assumes spork for janet-pm but it is NOT a dependency.
(use @install-time-syspath/spork/declare-cc)
(import @install-time-syspath/spork/pm)

# pull info.jdn so we don't duplicate symbols there and
# in declare-project below
(def info (-?> "./info.jdn" slurp parse))

(declare-project
  :name (info :name)
  :author (info :author)
  :description (info :description)
  :license (info :license)
  :dependencies (info :jpm-dependencies))

(declare-source
 :source "src/jayson.janet")

# It would be really heavy weigth to install spork and judge unless
# you are developing and running tests. That is what this is for.
# But never install outside a virtual-env
(task "pre-check" []
  (when (os/getenv "JANET_VIRTUAL_ENV")
    (each dependency (info :test-dependencies)
      (pm/pm-install dependency))))
