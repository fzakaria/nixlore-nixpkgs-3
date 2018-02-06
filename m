From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nmapsi4: init at 0.5-alpha1
Date: Tue, 06 Feb 2018 11:23:15 +0000
Message-ID: <34659.c363393398@nixpkgs.nixlore.dev>
In-Reply-To: <34659@nixpkgs.nixlore.dev>
References: <34659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34659#issuecomment-363393398
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34659&attempt_id=d2bff182-f16f-4af0-92a6-52b3afd083b4)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nhj0sbxfw0zbzs85v584vdlqlv5rnniz-nmapsi4-0.5-alpha1
shrinking /nix/store/nhj0sbxfw0zbzs85v584vdlqlv5rnniz-nmapsi4-0.5-alpha1/bin/nmapsi4
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/nhj0sbxfw0zbzs85v584vdlqlv5rnniz-nmapsi4-0.5-alpha1/bin
patching script interpreter paths in /nix/store/nhj0sbxfw0zbzs85v584vdlqlv5rnniz-nmapsi4-0.5-alpha1
checking for references to /build in /nix/store/nhj0sbxfw0zbzs85v584vdlqlv5rnniz-nmapsi4-0.5-alpha1...
postPatchMkspecs
postPatchMkspecs
/nix/store/nhj0sbxfw0zbzs85v584vdlqlv5rnniz-nmapsi4-0.5-alpha1
```
