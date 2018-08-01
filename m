From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-update: init at 1.5.2
Date: Wed, 01 Aug 2018 19:00:30 +0000
Message-ID: <40575.c409685824@nixpkgs.nixlore.dev>
In-Reply-To: <40575@nixpkgs.nixlore.dev>
References: <40575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40575#issuecomment-409685824
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40575&attempt_id=040792ae-85d4-4afe-9e3a-a625b66c6e7d)

Attempted: cargo-update

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yp74dbps6f34k1kh2ki5r6i74ral37z0-cargo-update-1.5.2
shrinking /nix/store/yp74dbps6f34k1kh2ki5r6i74ral37z0-cargo-update-1.5.2/bin/cargo-install-update-config
shrinking /nix/store/yp74dbps6f34k1kh2ki5r6i74ral37z0-cargo-update-1.5.2/bin/cargo-install-update
shrinking /nix/store/yp74dbps6f34k1kh2ki5r6i74ral37z0-cargo-update-1.5.2/lib/cargo-update/build_script_build
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yp74dbps6f34k1kh2ki5r6i74ral37z0-cargo-update-1.5.2/lib  /nix/store/yp74dbps6f34k1kh2ki5r6i74ral37z0-cargo-update-1.5.2/bin
patching script interpreter paths in /nix/store/yp74dbps6f34k1kh2ki5r6i74ral37z0-cargo-update-1.5.2
checking for references to /build in /nix/store/yp74dbps6f34k1kh2ki5r6i74ral37z0-cargo-update-1.5.2...
/nix/store/yp74dbps6f34k1kh2ki5r6i74ral37z0-cargo-update-1.5.2
```
