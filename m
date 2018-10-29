From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.aioprocessing: init at 1.0.1
Date: Mon, 29 Oct 2018 11:17:40 +0000
Message-ID: <49170.c433874060@nixpkgs.nixlore.dev>
In-Reply-To: <49170@nixpkgs.nixlore.dev>
References: <49170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49170#issuecomment-433874060
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49170&attempt_id=3682bf3e-aa40-429d-bb42-90819ddfda30)

Attempted: python3.pkgs.aioprocessing

The following builds were skipped because they don't evaluate on aarch64-linux: python2.pkgs.aioprocessing

Partial log (click to expand)
```
Installing collected packages: aioprocessing
Successfully installed aioprocessing-1.0.1
/build/aioprocessing-1.0.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/w6r8s9wx4mdjiqsr5qh8kdzb5m3y1m2f-python3.6-aioprocessing-1.0.1
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w6r8s9wx4mdjiqsr5qh8kdzb5m3y1m2f-python3.6-aioprocessing-1.0.1/lib
patching script interpreter paths in /nix/store/w6r8s9wx4mdjiqsr5qh8kdzb5m3y1m2f-python3.6-aioprocessing-1.0.1
checking for references to /build in /nix/store/w6r8s9wx4mdjiqsr5qh8kdzb5m3y1m2f-python3.6-aioprocessing-1.0.1...
/nix/store/w6r8s9wx4mdjiqsr5qh8kdzb5m3y1m2f-python3.6-aioprocessing-1.0.1
```
