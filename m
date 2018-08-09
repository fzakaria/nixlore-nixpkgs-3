From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virt-viewer: 6.0 -> 7.0
Date: Thu, 09 Aug 2018 18:32:55 +0000
Message-ID: <44666.c411854298@nixpkgs.nixlore.dev>
In-Reply-To: <44666@nixpkgs.nixlore.dev>
References: <44666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44666#issuecomment-411854298
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44666&attempt_id=1b5a0369-1309-494e-922e-b24b9e19a7c0)

Attempted: virt-viewer

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/03hj97y8l0dcx1hdkyyzwxfd61gy2369-virt-viewer-7.0
shrinking /nix/store/03hj97y8l0dcx1hdkyyzwxfd61gy2369-virt-viewer-7.0/bin/.remote-viewer-wrapped
shrinking /nix/store/03hj97y8l0dcx1hdkyyzwxfd61gy2369-virt-viewer-7.0/bin/.virt-viewer-wrapped
gzipping man pages under /nix/store/03hj97y8l0dcx1hdkyyzwxfd61gy2369-virt-viewer-7.0/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/03hj97y8l0dcx1hdkyyzwxfd61gy2369-virt-viewer-7.0/bin
patching script interpreter paths in /nix/store/03hj97y8l0dcx1hdkyyzwxfd61gy2369-virt-viewer-7.0
checking for references to /build in /nix/store/03hj97y8l0dcx1hdkyyzwxfd61gy2369-virt-viewer-7.0...
/nix/store/03hj97y8l0dcx1hdkyyzwxfd61gy2369-virt-viewer-7.0
```
