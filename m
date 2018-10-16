From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.libvirt: fix plugin output
Date: Tue, 16 Oct 2018 16:45:22 +0000
Message-ID: <48577.c430310752@nixpkgs.nixlore.dev>
In-Reply-To: <48577@nixpkgs.nixlore.dev>
References: <48577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48577#issuecomment-430310752
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48577&attempt_id=c067fe26-5f0e-4b90-88aa-847eb34f5e95)

Attempted: terraform-providers.libvirt

Partial log (click to expand)
```
github.com/dmacvicar/terraform-provider-libvirt
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rq2ks37alk8gph6inrlakbb23g9mrcmc-terraform-provider-libvirt-0.4-bin
shrinking /nix/store/rq2ks37alk8gph6inrlakbb23g9mrcmc-terraform-provider-libvirt-0.4-bin/bin/terraform-provider-libvirt_v0.4
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rq2ks37alk8gph6inrlakbb23g9mrcmc-terraform-provider-libvirt-0.4-bin/bin
patching script interpreter paths in /nix/store/rq2ks37alk8gph6inrlakbb23g9mrcmc-terraform-provider-libvirt-0.4-bin
checking for references to /build in /nix/store/rq2ks37alk8gph6inrlakbb23g9mrcmc-terraform-provider-libvirt-0.4-bin...
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
```
