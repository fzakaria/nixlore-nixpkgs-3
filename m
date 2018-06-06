From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] h2o: 2.2.4 -> 2.2.5
Date: Wed, 06 Jun 2018 11:03:00 +0000
Message-ID: <41561.c395029735@nixpkgs.nixlore.dev>
In-Reply-To: <41561@nixpkgs.nixlore.dev>
References: <41561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41561#issuecomment-395029735
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41561&attempt_id=d43b261c-aa12-4081-942e-43a52b4cfa63)

Attempted: h2o

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/dwz174x5lsj14gm3a89rhpw2mb4wciap-h2o-2.2.5/lib  /nix/store/dwz174x5lsj14gm3a89rhpw2mb4wciap-h2o-2.2.5/bin
patching script interpreter paths in /nix/store/dwz174x5lsj14gm3a89rhpw2mb4wciap-h2o-2.2.5
/nix/store/dwz174x5lsj14gm3a89rhpw2mb4wciap-h2o-2.2.5/share/h2o/start_server: interpreter directive changed from " /bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/dwz174x5lsj14gm3a89rhpw2mb4wciap-h2o-2.2.5/share/h2o/setuidgid: interpreter directive changed from " /bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/dwz174x5lsj14gm3a89rhpw2mb4wciap-h2o-2.2.5/share/h2o/fastcgi-cgi: interpreter directive changed from " /bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/dwz174x5lsj14gm3a89rhpw2mb4wciap-h2o-2.2.5/share/h2o/kill-on-close: interpreter directive changed from " /bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/dwz174x5lsj14gm3a89rhpw2mb4wciap-h2o-2.2.5/share/h2o/annotate-backtrace-symbols: interpreter directive changed from " /bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/dwz174x5lsj14gm3a89rhpw2mb4wciap-h2o-2.2.5/share/h2o/fetch-ocsp-response: interpreter directive changed from " /bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/dwz174x5lsj14gm3a89rhpw2mb4wciap-h2o-2.2.5...
/nix/store/dwz174x5lsj14gm3a89rhpw2mb4wciap-h2o-2.2.5
```
