From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] h2o: 2.2.4 -> 2.2.5
Date: Wed, 06 Jun 2018 11:03:01 +0000
Message-ID: <41561.c395029740@nixpkgs.nixlore.dev>
In-Reply-To: <41561@nixpkgs.nixlore.dev>
References: <41561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41561#issuecomment-395029740
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41561&attempt_id=a4967eb6-c6ac-4910-b4bf-95b3c18db8d5)

Attempted: h2o

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/sryq6j235hylhs4vcvc9wzpy4ql9j1r0-h2o-2.2.5/lib  /nix/store/sryq6j235hylhs4vcvc9wzpy4ql9j1r0-h2o-2.2.5/bin
patching script interpreter paths in /nix/store/sryq6j235hylhs4vcvc9wzpy4ql9j1r0-h2o-2.2.5
/nix/store/sryq6j235hylhs4vcvc9wzpy4ql9j1r0-h2o-2.2.5/share/h2o/start_server: interpreter directive changed from " /bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
/nix/store/sryq6j235hylhs4vcvc9wzpy4ql9j1r0-h2o-2.2.5/share/h2o/setuidgid: interpreter directive changed from " /bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
/nix/store/sryq6j235hylhs4vcvc9wzpy4ql9j1r0-h2o-2.2.5/share/h2o/kill-on-close: interpreter directive changed from " /bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
/nix/store/sryq6j235hylhs4vcvc9wzpy4ql9j1r0-h2o-2.2.5/share/h2o/fetch-ocsp-response: interpreter directive changed from " /bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
/nix/store/sryq6j235hylhs4vcvc9wzpy4ql9j1r0-h2o-2.2.5/share/h2o/fastcgi-cgi: interpreter directive changed from " /bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
/nix/store/sryq6j235hylhs4vcvc9wzpy4ql9j1r0-h2o-2.2.5/share/h2o/annotate-backtrace-symbols: interpreter directive changed from " /bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/sryq6j235hylhs4vcvc9wzpy4ql9j1r0-h2o-2.2.5...
/nix/store/sryq6j235hylhs4vcvc9wzpy4ql9j1r0-h2o-2.2.5
```
