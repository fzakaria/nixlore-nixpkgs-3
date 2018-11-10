From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cheat: 2.2.3 -> 2.3.1
Date: Sat, 10 Nov 2018 07:37:57 +0000
Message-ID: <50139.c437565302@nixpkgs.nixlore.dev>
In-Reply-To: <50139@nixpkgs.nixlore.dev>
References: <50139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50139#issuecomment-437565302
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50139&attempt_id=570beac9-749a-420b-a87e-3e81063fcf82)

Attempted: cheat

Partial log (click to expand)
```
Successfully installed cheat-2.3.1
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/n41bn4hf6f78aq1zhislxw8cadfn05rz-cheat-2.3.1
gzipping man pages under /nix/store/n41bn4hf6f78aq1zhislxw8cadfn05rz-cheat-2.3.1/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n41bn4hf6f78aq1zhislxw8cadfn05rz-cheat-2.3.1/lib  /nix/store/n41bn4hf6f78aq1zhislxw8cadfn05rz-cheat-2.3.1/bin
patching script interpreter paths in /nix/store/n41bn4hf6f78aq1zhislxw8cadfn05rz-cheat-2.3.1
checking for references to /build in /nix/store/n41bn4hf6f78aq1zhislxw8cadfn05rz-cheat-2.3.1...
wrapping `/nix/store/n41bn4hf6f78aq1zhislxw8cadfn05rz-cheat-2.3.1/bin/cheat'...
```
