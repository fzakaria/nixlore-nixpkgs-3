From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.gexiv2: re-enable bindings
Date: Fri, 02 Feb 2018 13:26:44 +0000
Message-ID: <34525.c362585775@nixpkgs.nixlore.dev>
In-Reply-To: <34525@nixpkgs.nixlore.dev>
References: <34525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34525#issuecomment-362585775
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34525&attempt_id=none)

Partial log (click to expand)
```
shrinking /nix/store/4z1z3mxzzvc8sasd523bp7rp7xxd1aqa-shotwell-0.27.2/lib/shotwell/plugins/builtin/libshotwell-publishing-extras.so
shrinking /nix/store/4z1z3mxzzvc8sasd523bp7rp7xxd1aqa-shotwell-0.27.2/lib/shotwell/plugins/builtin/libshotwell-transitions.so
shrinking /nix/store/4z1z3mxzzvc8sasd523bp7rp7xxd1aqa-shotwell-0.27.2/lib/shotwell/plugins/builtin/libshotwell-publishing.so
shrinking /nix/store/4z1z3mxzzvc8sasd523bp7rp7xxd1aqa-shotwell-0.27.2/lib/libshotwell-plugin-common.so.0.27.2
gzipping man pages under /nix/store/4z1z3mxzzvc8sasd523bp7rp7xxd1aqa-shotwell-0.27.2/share/man/
strip is /nix/store/mdyy001q67hiks0g24ra53z7ckm4jfr4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/4z1z3mxzzvc8sasd523bp7rp7xxd1aqa-shotwell-0.27.2/lib  /nix/store/4z1z3mxzzvc8sasd523bp7rp7xxd1aqa-shotwell-0.27.2/libexec  /nix/store/4z1z3mxzzvc8sasd523bp7rp7xxd1aqa-shotwell-0.27.2/bin 
patching script interpreter paths in /nix/store/4z1z3mxzzvc8sasd523bp7rp7xxd1aqa-shotwell-0.27.2
/nix/store/4z1z3mxzzvc8sasd523bp7rp7xxd1aqa-shotwell-0.27.2/libexec/shotwell/.shotwell-settings-migrator-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-shotwell-0.27.2.drv-0 in /nix/store/4z1z3mxzzvc8sasd523bp7rp7xxd1aqa-shotwell-0.27.2...
```
