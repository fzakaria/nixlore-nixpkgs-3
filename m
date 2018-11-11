From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] armadillo: 9.100.5 -> 9.200.4
Date: Sun, 11 Nov 2018 00:32:32 +0000
Message-ID: <50199.c437633250@nixpkgs.nixlore.dev>
In-Reply-To: <50199@nixpkgs.nixlore.dev>
References: <50199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50199#issuecomment-437633250
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50199&attempt_id=0e26ca4f-5607-4bde-9bf9-88caf475d95b)

Attempted: armadillo, gnss-sdr

Partial log (click to expand)
```
shrinking /nix/store/j0a08jwlvmw4s3s9km7sshnbrqlr0zif-gnss-sdr-0.0.9/bin/gnss-sdr
shrinking /nix/store/j0a08jwlvmw4s3s9km7sshnbrqlr0zif-gnss-sdr-0.0.9/bin/volk_gnsssdr-config-info
shrinking /nix/store/j0a08jwlvmw4s3s9km7sshnbrqlr0zif-gnss-sdr-0.0.9/bin/volk_gnsssdr_profile
gzipping man pages under /nix/store/j0a08jwlvmw4s3s9km7sshnbrqlr0zif-gnss-sdr-0.0.9/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/j0a08jwlvmw4s3s9km7sshnbrqlr0zif-gnss-sdr-0.0.9/bin
patching script interpreter paths in /nix/store/j0a08jwlvmw4s3s9km7sshnbrqlr0zif-gnss-sdr-0.0.9
checking for references to /build in /nix/store/j0a08jwlvmw4s3s9km7sshnbrqlr0zif-gnss-sdr-0.0.9...
/nix/store/fxcrmlhhs2xcymslgn7lx0bkbq275206-armadillo-9.200.4
/nix/store/j0a08jwlvmw4s3s9km7sshnbrqlr0zif-gnss-sdr-0.0.9
```
