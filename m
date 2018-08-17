From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armadillo: 8.600.0 -> 9.100.5
Date: Fri, 17 Aug 2018 14:18:26 +0000
Message-ID: <45266.c413880614@nixpkgs.nixlore.dev>
In-Reply-To: <45266@nixpkgs.nixlore.dev>
References: <45266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45266#issuecomment-413880614
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45266&attempt_id=2e03273a-db12-41d9-83c7-ac227ea1f7d4)

Attempted: armadillo

Partial log (click to expand)
```
-- Installing: /nix/store/bk2ww7f6xlm5clwznk3qphjgv1ksy95n-armadillo-9.100.5/share/Armadillo/CMake/ArmadilloConfig.cmake
-- Installing: /nix/store/bk2ww7f6xlm5clwznk3qphjgv1ksy95n-armadillo-9.100.5/share/Armadillo/CMake/ArmadilloConfigVersion.cmake
-- Installing: /nix/store/bk2ww7f6xlm5clwznk3qphjgv1ksy95n-armadillo-9.100.5/lib/pkgconfig/armadillo.pc
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bk2ww7f6xlm5clwznk3qphjgv1ksy95n-armadillo-9.100.5
shrinking /nix/store/bk2ww7f6xlm5clwznk3qphjgv1ksy95n-armadillo-9.100.5/lib/libarmadillo.so.9.100.5
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bk2ww7f6xlm5clwznk3qphjgv1ksy95n-armadillo-9.100.5/lib
patching script interpreter paths in /nix/store/bk2ww7f6xlm5clwznk3qphjgv1ksy95n-armadillo-9.100.5
checking for references to /build in /nix/store/bk2ww7f6xlm5clwznk3qphjgv1ksy95n-armadillo-9.100.5...
```
