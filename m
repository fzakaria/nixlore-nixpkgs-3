From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Dlang update
Date: Tue, 17 Apr 2018 03:35:25 +0000
Message-ID: <38958.c381825684@nixpkgs.nixlore.dev>
In-Reply-To: <38958@nixpkgs.nixlore.dev>
References: <38958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38958#issuecomment-381825684
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38958&attempt_id=979f2dfd-a0f4-451b-b6a0-15b5c462924a)

Attempted: dmd, dtools, dub

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pvq2m0c85padb48lcdsxcyqi6q78gfvy-dubUnittests-1.8.1
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/pvq2m0c85padb48lcdsxcyqi6q78gfvy-dubUnittests-1.8.1
checking for references to /build in /nix/store/pvq2m0c85padb48lcdsxcyqi6q78gfvy-dubUnittests-1.8.1...
building '/nix/store/sqdnhd0cl6f1n1xwchf3wc19k5px42g6-dub-1.8.1.drv'...
installing
/nix/store/pgfszpxbn8bypyh4m5d4h40vyas8rayh-dmd-2.079.1
/nix/store/7p3xw9d8lplr31a3g2nna0ngzqjzk2vw-dtools-2.079.1
/nix/store/pwxzfp9ppp68a7nqpk9hkviygh9g2lpk-dub-1.8.1
```
