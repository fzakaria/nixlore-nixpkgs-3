From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Python CAN support
Date: Fri, 02 Feb 2018 10:17:49 +0000
Message-ID: <34473.c362545822@nixpkgs.nixlore.dev>
In-Reply-To: <34473@nixpkgs.nixlore.dev>
References: <34473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34473#issuecomment-362545822
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34473&attempt_id=5c44a7ab-6ee3-4aa7-99a5-fef6ac75ef45)

Partial log (click to expand)
```
Successfully installed canopen-0.5.1
/tmp/nix-build-python3.6-canopen-0.5.1.drv-0/canopen-0.5.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sg6mvlqi6g5j3z9kmlbrv1hrhyn6laq3-python3.6-canopen-0.5.1
strip is /nix/store/mdyy001q67hiks0g24ra53z7ckm4jfr4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/sg6mvlqi6g5j3z9kmlbrv1hrhyn6laq3-python3.6-canopen-0.5.1/lib 
patching script interpreter paths in /nix/store/sg6mvlqi6g5j3z9kmlbrv1hrhyn6laq3-python3.6-canopen-0.5.1
checking for references to /tmp/nix-build-python3.6-canopen-0.5.1.drv-0 in /nix/store/sg6mvlqi6g5j3z9kmlbrv1hrhyn6laq3-python3.6-canopen-0.5.1...
/nix/store/vl0s2prrnqdnardxq3jx092k5nkmcmsi-python2.7-canopen-0.5.1
/nix/store/sg6mvlqi6g5j3z9kmlbrv1hrhyn6laq3-python3.6-canopen-0.5.1
```
