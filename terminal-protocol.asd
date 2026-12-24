(defsystem "terminal-protocol"
  :version "0.2.0"
  :description "CLOS headless terminal-emulator protocol for cl-stack (feed octets, frames, input encoding, host effects)"
  :author "Nikolai Matiushev"
  :license "MIT"
  :depends-on ()
  :serial t
  :pathname "src"
  :components ((:file "package")
               (:file "conditions")
               (:file "types")
               (:file "width")
               (:file "keys")
               (:file "modes")
               (:file "host")
               (:file "protocol")
               (:file "snapshot")
               (:file "text-ops")
               (:file "images"))
  :in-order-to ((test-op (test-op "terminal-protocol/tests"))))

(defsystem "terminal-protocol/tests"
  :depends-on ("terminal-protocol" (:version "rove" "0.15.1") (:version "rove-fixtures" "0.1.2"))
  :pathname "tests"
  :serial t
  :components ((:file "package")
               (:file "mock-backend")
               (:file "types-test")
               (:file "protocol-test")
               (:file "host-test")
               (:file "text-ops-test"))
  :perform (test-op (o c)
             (unless (symbol-call :rove :run c)
               (error "tests failed for ~A" (component-name c)))))
