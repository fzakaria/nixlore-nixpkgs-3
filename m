From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appdaemon: 3.0.1 -> 3.0.2
Date: Thu, 01 Nov 2018 10:28:12 +0000
Message-ID: <49581.c434998675@nixpkgs.nixlore.dev>
In-Reply-To: <49581@nixpkgs.nixlore.dev>
References: <49581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49581#issuecomment-434998675
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49581&attempt_id=099179a4-4d6a-4dc8-bd8f-8e71711de79a)

Attempted: appdaemon

Partial log (click to expand)
```
Successfully installed appdaemon-3.0.2
/build/appdaemon-3.0.2
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xc84nckn14kkz7swqkyjm9ygcpcrs0gl-appdaemon-3.0.2
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xc84nckn14kkz7swqkyjm9ygcpcrs0gl-appdaemon-3.0.2/lib  /nix/store/xc84nckn14kkz7swqkyjm9ygcpcrs0gl-appdaemon-3.0.2/bin
patching script interpreter paths in /nix/store/xc84nckn14kkz7swqkyjm9ygcpcrs0gl-appdaemon-3.0.2
checking for references to /build in /nix/store/xc84nckn14kkz7swqkyjm9ygcpcrs0gl-appdaemon-3.0.2...
wrapping `/nix/store/xc84nckn14kkz7swqkyjm9ygcpcrs0gl-appdaemon-3.0.2/bin/appdaemon'...
/nix/store/xc84nckn14kkz7swqkyjm9ygcpcrs0gl-appdaemon-3.0.2
```
