From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wireguard-go: init at 0.0.20180514
Date: Sat, 19 May 2018 09:03:01 +0000
Message-ID: <40758.c390391174@nixpkgs.nixlore.dev>
In-Reply-To: <40758@nixpkgs.nixlore.dev>
References: <40758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40758#issuecomment-390391174
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40758&attempt_id=11ab89de-cd4e-49a4-8bfe-0abe86fbdcdb)

Attempted: wireguard-go

Partial log (click to expand)
```
/private/tmp/nix-build-wireguard-go-0.0.20180514.drv-0
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/nhmb859rvs716s9d0dlfx434v9i3sr01-wireguard-go-0.0.20180514-bin/bin
patching script interpreter paths in /nix/store/nhmb859rvs716s9d0dlfx434v9i3sr01-wireguard-go-0.0.20180514-bin
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/bs2ridpabx9c1vyhqnv4xccsv2djg8cn-wireguard-go-0.0.20180514
/nix/store/bs2ridpabx9c1vyhqnv4xccsv2djg8cn-wireguard-go-0.0.20180514/share/go/src/wireguard-go/generate-vendor.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/bs2ridpabx9c1vyhqnv4xccsv2djg8cn-wireguard-go-0.0.20180514/share/go/src/wireguard-go/tests/netns.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/nhmb859rvs716s9d0dlfx434v9i3sr01-wireguard-go-0.0.20180514-bin
```
