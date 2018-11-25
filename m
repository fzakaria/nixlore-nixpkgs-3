From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terragrunt: 0.17.2 -> 0.17.3
Date: Sun, 25 Nov 2018 19:31:22 +0000
Message-ID: <51035.c441465848@nixpkgs.nixlore.dev>
In-Reply-To: <51035@nixpkgs.nixlore.dev>
References: <51035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51035#issuecomment-441465848
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51035&attempt_id=a5822ec2-3b31-4683-ae3c-db078b79c43b)

Attempted: terragrunt

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pmp2ijqspfcaa57nfbg1sxc57bqcc94q-terragrunt-0.17.3-bin
shrinking /nix/store/pmp2ijqspfcaa57nfbg1sxc57bqcc94q-terragrunt-0.17.3-bin/bin/.terragrunt-wrapped
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pmp2ijqspfcaa57nfbg1sxc57bqcc94q-terragrunt-0.17.3-bin/bin
patching script interpreter paths in /nix/store/pmp2ijqspfcaa57nfbg1sxc57bqcc94q-terragrunt-0.17.3-bin
checking for references to /build in /nix/store/pmp2ijqspfcaa57nfbg1sxc57bqcc94q-terragrunt-0.17.3-bin...
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
/nix/store/pmp2ijqspfcaa57nfbg1sxc57bqcc94q-terragrunt-0.17.3-bin
```
