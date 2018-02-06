From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nmapsi4: init at 0.5-alpha1
Date: Tue, 06 Feb 2018 11:23:33 +0000
Message-ID: <34659.c363393459@nixpkgs.nixlore.dev>
In-Reply-To: <34659@nixpkgs.nixlore.dev>
References: <34659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34659#issuecomment-363393459
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34659&attempt_id=none)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/f6cgvhzxzp2s0q2fa7llc1yf4wd21g7d-nmapsi4-0.5-alpha1
shrinking /nix/store/f6cgvhzxzp2s0q2fa7llc1yf4wd21g7d-nmapsi4-0.5-alpha1/bin/nmapsi4
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/f6cgvhzxzp2s0q2fa7llc1yf4wd21g7d-nmapsi4-0.5-alpha1/bin 
patching script interpreter paths in /nix/store/f6cgvhzxzp2s0q2fa7llc1yf4wd21g7d-nmapsi4-0.5-alpha1
checking for references to /tmp/nix-build-nmapsi4-0.5-alpha1.drv-0 in /nix/store/f6cgvhzxzp2s0q2fa7llc1yf4wd21g7d-nmapsi4-0.5-alpha1...
postPatchMkspecs
postPatchMkspecs
/nix/store/f6cgvhzxzp2s0q2fa7llc1yf4wd21g7d-nmapsi4-0.5-alpha1
```
