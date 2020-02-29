From: "mmequignon" <mmequignon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: next-browser : UI is blank
Date: Sat, 29 Feb 2020 15:31:10 +0000
Message-ID: <81367.c592956866@nixpkgs.nixlore.dev>
In-Reply-To: <81367@nixpkgs.nixlore.dev>
References: <81367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81367#issuecomment-592956866
X-GitHub-Login: mmequignon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure :
```bash
Next version 1.4.0
Loading configuration from #P"/home/matthieu/.config/next/init.lisp"...
 <WARN> [16:29:20] next utility.lisp (setf get-default) -
  The (setf (get-default ...)) and (add-to-default-list ...) forms are deprecated.
 <INFO> [16:29:20] next remote.lisp (initialize-instance :after remote-interface) -
  D-Bus addresses: (#<Unix socket address: @"/tmp/dbus-Oy8VzgpqSN">)
 <INFO> [16:29:20] next remote.lisp (initialize-instance :after remote-interface) -
  Bus connection name: :1.824
 <INFO> [16:29:20] next port.lisp (run-program port) -
  Current directory: /home/matthieu/
 <INFO> [16:29:20] next port.lisp (run-program port) -
  Platform port path: /nix/store/wwd29hwja4p8qhgvbbdbzhicd3xc6rps-next-gtk-webkit-1.4.0/bin/next-gtk-webkit
 <INFO> [16:29:20] next port.lisp (run-program port) -
  Platform port arguments: NIL
 <INFO> [16:29:20] next port.lisp (run-program port) -
  Platform port log file: /home/matthieu/.local/share/next/next-gtk-webkit.log
 <WARN> [16:29:20] next remote.lisp (current-buffer) -
  No active window, picking last active buffer.
 <INFO> [16:29:20] next session.lisp (restore-sexp-session form-fun-4) -
  Restoring (https://github.com/  The world’s leading software development platform · GitHub
             https://linuxfr.org/  Accueil - LinuxFr.org
             https://www.google.com/  )
 <INFO> [16:29:21] next minibuffer.lisp (echo form-fun-6) -
  "Loading global history of 7 URLs."
 <INFO> [16:29:21] next minibuffer.lisp (echo form-fun-6) -
  "Finished loading: https://github.com/."
 <INFO> [16:29:21] next minibuffer.lisp (echo form-fun-6) -
  "Finished loading: https://linuxfr.org/."
 <INFO> [16:29:21] next minibuffer.lisp (echo form-fun-6) -
  "Finished loading: https://www.google.com/."
 <INFO> [16:29:21] next minibuffer.lisp (echo form-fun-6) -
  "Loading: https://linuxfr.org/."
 <INFO> [16:29:21] next minibuffer.lisp (echo form-fun-6) -
  "Loading: https://github.com/."
 <INFO> [16:29:21] next minibuffer.lisp (echo form-fun-6) -
  "Loading: https://www.google.com/."
 <INFO> [16:29:21] next minibuffer.lisp (echo form-fun-6) -
  "Loading: https://github.com/."
 <INFO> [16:29:21] next minibuffer.lisp (echo form-fun-6) -
  "Loading: https://linuxfr.org/."
 <INFO> [16:29:21] next minibuffer.lisp (echo form-fun-6) -
  "Loading: https://www.google.com/."
 <INFO> [16:29:22] next minibuffer.lisp (echo form-fun-6) -
  "Finished loading: https://linuxfr.org/."
 <INFO> [16:29:22] next minibuffer.lisp (echo form-fun-6) -
  "Finished loading: https://github.com/."
 <INFO> [16:29:25] next minibuffer.lisp (echo form-fun-6) -
  "Finished loading: https://www.google.com/."
```
