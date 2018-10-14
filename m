From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kind: init at 2ae73f8e
Date: Sun, 14 Oct 2018 09:02:54 +0000
Message-ID: <47967.c429608394@nixpkgs.nixlore.dev>
In-Reply-To: <47967@nixpkgs.nixlore.dev>
References: <47967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47967#issuecomment-429608394
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47967&attempt_id=f7610473-49b1-48c7-a1ed-6e318c97939b)

Attempted: kind

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dfgsr6xwyff0myrjl8shx49bvbcg46ps-kind-20181003-2ae73f8-bin
shrinking /nix/store/dfgsr6xwyff0myrjl8shx49bvbcg46ps-kind-20181003-2ae73f8-bin/bin/kind
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dfgsr6xwyff0myrjl8shx49bvbcg46ps-kind-20181003-2ae73f8-bin/bin
patching script interpreter paths in /nix/store/dfgsr6xwyff0myrjl8shx49bvbcg46ps-kind-20181003-2ae73f8-bin
checking for references to /build in /nix/store/dfgsr6xwyff0myrjl8shx49bvbcg46ps-kind-20181003-2ae73f8-bin...
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
/nix/store/dfgsr6xwyff0myrjl8shx49bvbcg46ps-kind-20181003-2ae73f8-bin
```
