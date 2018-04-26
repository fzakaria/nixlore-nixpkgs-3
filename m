From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] .version: don't read from `.version` and deduplicate `.version-suffix` references
Date: Thu, 26 Apr 2018 19:19:50 +0000
Message-ID: <39416.c384760052@nixpkgs.nixlore.dev>
In-Reply-To: <39416@nixpkgs.nixlore.dev>
References: <39416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39416#issuecomment-384760052
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39416&attempt_id=b0ffecdd-42d2-47e1-87ad-165ce083f16a)

Attempted: osquery

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/c5lsaw4ixz0h315fys14bzrz4d6z53ya-osquery-3.2.2
shrinking /nix/store/c5lsaw4ixz0h315fys14bzrz4d6z53ya-osquery-3.2.2/bin/osqueryd
shrinking /nix/store/c5lsaw4ixz0h315fys14bzrz4d6z53ya-osquery-3.2.2/bin/osqueryi
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c5lsaw4ixz0h315fys14bzrz4d6z53ya-osquery-3.2.2/bin
patching script interpreter paths in /nix/store/c5lsaw4ixz0h315fys14bzrz4d6z53ya-osquery-3.2.2
/nix/store/c5lsaw4ixz0h315fys14bzrz4d6z53ya-osquery-3.2.2/etc/init.d/osqueryd: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/c5lsaw4ixz0h315fys14bzrz4d6z53ya-osquery-3.2.2...
/nix/store/c5lsaw4ixz0h315fys14bzrz4d6z53ya-osquery-3.2.2
```
