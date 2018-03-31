From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epoxy: explicitly search libGL path as fallback
Date: Sat, 31 Mar 2018 04:30:27 +0000
Message-ID: <38168.c377665211@nixpkgs.nixlore.dev>
In-Reply-To: <38168@nixpkgs.nixlore.dev>
References: <38168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38168#issuecomment-377665211
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38168&attempt_id=e0b2606e-11c1-48bb-b140-5f19c739d3d0)

Attempted: epoxy

Partial log (click to expand)
```
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h89js41hjnpd23ixaf1kqdw9amksqhcy-epoxy-1.5.0/lib
patching script interpreter paths in /nix/store/h89js41hjnpd23ixaf1kqdw9amksqhcy-epoxy-1.5.0
checking for references to /build in /nix/store/h89js41hjnpd23ixaf1kqdw9amksqhcy-epoxy-1.5.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/knz1nzcmvclrn946f1fny4zsxmgbvgqf-epoxy-1.5.0-dev
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/knz1nzcmvclrn946f1fny4zsxmgbvgqf-epoxy-1.5.0-dev/lib
patching script interpreter paths in /nix/store/knz1nzcmvclrn946f1fny4zsxmgbvgqf-epoxy-1.5.0-dev
checking for references to /build in /nix/store/knz1nzcmvclrn946f1fny4zsxmgbvgqf-epoxy-1.5.0-dev...
/nix/store/h89js41hjnpd23ixaf1kqdw9amksqhcy-epoxy-1.5.0
```
