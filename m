From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaws: 2.0.4 -> 2.0.5
Date: Fri, 13 Apr 2018 05:34:07 +0000
Message-ID: <38888.c381028665@nixpkgs.nixlore.dev>
In-Reply-To: <38888@nixpkgs.nixlore.dev>
References: <38888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38888#issuecomment-381028665
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38888&attempt_id=fd7827ab-cd05-41b5-acc1-67d7d361cee9)

Attempted: yaws

Partial log (click to expand)
```
shrinking /nix/store/iwvs5g4q3703vdg3qqx3zh3lalpnpgvk-yaws-2.0.5/lib/yaws-2.0.5/priv/epam
shrinking /nix/store/iwvs5g4q3703vdg3qqx3zh3lalpnpgvk-yaws-2.0.5/lib/yaws-2.0.5/priv/lib/yaws_sendfile_drv.so
shrinking /nix/store/iwvs5g4q3703vdg3qqx3zh3lalpnpgvk-yaws-2.0.5/lib/yaws-2.0.5/priv/lib/setuid_drv.so
gzipping man pages under /nix/store/iwvs5g4q3703vdg3qqx3zh3lalpnpgvk-yaws-2.0.5/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/iwvs5g4q3703vdg3qqx3zh3lalpnpgvk-yaws-2.0.5/lib  /nix/store/iwvs5g4q3703vdg3qqx3zh3lalpnpgvk-yaws-2.0.5/bin
patching script interpreter paths in /nix/store/iwvs5g4q3703vdg3qqx3zh3lalpnpgvk-yaws-2.0.5
/nix/store/iwvs5g4q3703vdg3qqx3zh3lalpnpgvk-yaws-2.0.5/bin/yaws: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/iwvs5g4q3703vdg3qqx3zh3lalpnpgvk-yaws-2.0.5...
/nix/store/iwvs5g4q3703vdg3qqx3zh3lalpnpgvk-yaws-2.0.5
```
