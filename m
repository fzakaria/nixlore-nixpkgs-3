From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-update: fix darwin build
Date: Thu, 13 Sep 2018 20:54:27 +0000
Message-ID: <46625.c421149757@nixpkgs.nixlore.dev>
In-Reply-To: <46625@nixpkgs.nixlore.dev>
References: <46625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46625#issuecomment-421149757
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46625&attempt_id=8956816d-7681-46c3-be62-143e3183b379)

Attempted: cargo-update

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9vpzkazrsb9gv8k68m78mzzx9nryf14b-cargo-update-1.5.2
shrinking /nix/store/9vpzkazrsb9gv8k68m78mzzx9nryf14b-cargo-update-1.5.2/bin/cargo-install-update-config
shrinking /nix/store/9vpzkazrsb9gv8k68m78mzzx9nryf14b-cargo-update-1.5.2/bin/cargo-install-update
shrinking /nix/store/9vpzkazrsb9gv8k68m78mzzx9nryf14b-cargo-update-1.5.2/lib/cargo-update/build_script_build
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9vpzkazrsb9gv8k68m78mzzx9nryf14b-cargo-update-1.5.2/lib  /nix/store/9vpzkazrsb9gv8k68m78mzzx9nryf14b-cargo-update-1.5.2/bin
patching script interpreter paths in /nix/store/9vpzkazrsb9gv8k68m78mzzx9nryf14b-cargo-update-1.5.2
checking for references to /build in /nix/store/9vpzkazrsb9gv8k68m78mzzx9nryf14b-cargo-update-1.5.2...
/nix/store/9vpzkazrsb9gv8k68m78mzzx9nryf14b-cargo-update-1.5.2
```
