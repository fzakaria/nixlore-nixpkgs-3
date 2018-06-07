From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.autograd: init at 1.2
Date: Thu, 07 Jun 2018 02:59:42 +0000
Message-ID: <41558.c395277311@nixpkgs.nixlore.dev>
In-Reply-To: <41558@nixpkgs.nixlore.dev>
References: <41558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41558#issuecomment-395277311
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41558&attempt_id=ff6cf899-bfb6-42b7-bcc1-d09d97cf56c4)

Attempted: python3.pkgs.autograd, python2.pkgs.autograd

Partial log (click to expand)
```
Successfully installed autograd-1.2
/build/autograd-1.2
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/87xnnwip1s9fdravby51cki4dyyhsr7k-python3.6-autograd-1.2
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/87xnnwip1s9fdravby51cki4dyyhsr7k-python3.6-autograd-1.2/lib
patching script interpreter paths in /nix/store/87xnnwip1s9fdravby51cki4dyyhsr7k-python3.6-autograd-1.2
checking for references to /build in /nix/store/87xnnwip1s9fdravby51cki4dyyhsr7k-python3.6-autograd-1.2...
/nix/store/87xnnwip1s9fdravby51cki4dyyhsr7k-python3.6-autograd-1.2
/nix/store/3ijgc70r9szwsngmkgqafv4nh84rc8fq-python2.7-autograd-1.2
```
