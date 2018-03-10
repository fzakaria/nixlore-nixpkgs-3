From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.mongolite: fix build
Date: Sat, 10 Mar 2018 09:06:43 +0000
Message-ID: <36724.c372015315@nixpkgs.nixlore.dev>
In-Reply-To: <36724@nixpkgs.nixlore.dev>
References: <36724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36724#issuecomment-372015315
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36724&attempt_id=999028b0-2e95-4f8e-b29e-c1f28d563b02)

Partial log (click to expand)
```
** building package indices
** testing if installed package can be loaded
* DONE (mongolite)
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/maqldsxq5w4zsi6a760zs56hrwyq526a-r-mongolite-1.5
shrinking /nix/store/maqldsxq5w4zsi6a760zs56hrwyq526a-r-mongolite-1.5/library/mongolite/libs/mongolite.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/maqldsxq5w4zsi6a760zs56hrwyq526a-r-mongolite-1.5
checking for references to /tmp/nix-build-r-mongolite-1.5.drv-0 in /nix/store/maqldsxq5w4zsi6a760zs56hrwyq526a-r-mongolite-1.5...
/nix/store/maqldsxq5w4zsi6a760zs56hrwyq526a-r-mongolite-1.5
```
