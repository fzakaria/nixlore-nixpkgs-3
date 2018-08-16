From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland-protocols: 1.15 -> 1.16
Date: Thu, 16 Aug 2018 22:00:40 +0000
Message-ID: <45123.c413697794@nixpkgs.nixlore.dev>
In-Reply-To: <45123@nixpkgs.nixlore.dev>
References: <45123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45123#issuecomment-413697794
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45123&attempt_id=645a3424-86f7-4bfd-b3b5-aae9b0bb89b5)

Attempted: wayland-protocols

Partial log (click to expand)
```
 /nix/store/h4vlhar9q3igmyadghcjw6z27gnx75f8-coreutils-8.29/bin/install -c -m 644  unstable/text-input/text-input-unstable-v1.xml unstable/text-input/text-input-unstable-v3.xml '/nix/store/f43qqi13n5jvm16pw98p1chn35kzdar7-wayland-protocols-1.16/share/wayland-protocols/unstable/text-input'
 /nix/store/h4vlhar9q3igmyadghcjw6z27gnx75f8-coreutils-8.29/bin/mkdir -p '/nix/store/f43qqi13n5jvm16pw98p1chn35kzdar7-wayland-protocols-1.16/share/wayland-protocols/unstable/xwayland-keyboard-grab'
 /nix/store/h4vlhar9q3igmyadghcjw6z27gnx75f8-coreutils-8.29/bin/install -c -m 644  unstable/xwayland-keyboard-grab/xwayland-keyboard-grab-unstable-v1.xml '/nix/store/f43qqi13n5jvm16pw98p1chn35kzdar7-wayland-protocols-1.16/share/wayland-protocols/unstable/xwayland-keyboard-grab'
make[1]: Leaving directory '/build/wayland-protocols-1.16'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/f43qqi13n5jvm16pw98p1chn35kzdar7-wayland-protocols-1.16
strip is /nix/store/ibqlkz3g28vg3xzdjdvzdll722xc0ps9-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/f43qqi13n5jvm16pw98p1chn35kzdar7-wayland-protocols-1.16
checking for references to /build in /nix/store/f43qqi13n5jvm16pw98p1chn35kzdar7-wayland-protocols-1.16...
/nix/store/f43qqi13n5jvm16pw98p1chn35kzdar7-wayland-protocols-1.16
```
