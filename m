From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.uncertainties: 3.0.2 -> 3.0.3
Date: Fri, 09 Nov 2018 00:04:49 +0000
Message-ID: <49958.c437201909@nixpkgs.nixlore.dev>
In-Reply-To: <49958@nixpkgs.nixlore.dev>
References: <49958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49958#issuecomment-437201909
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49958&attempt_id=9fb90d09-6e66-47fd-8573-0616d0518ae9)

Attempted: python36Packages.uncertainties

Partial log (click to expand)
```
/private/tmp/nix-build-python3.6-uncertainties-3.0.3.drv-0/uncertainties-3.0.3/dist /private/tmp/nix-build-python3.6-uncertainties-3.0.3.drv-0/uncertainties-3.0.3
Processing ./uncertainties-3.0.3-py3-none-any.whl
Installing collected packages: uncertainties
Successfully installed uncertainties-3.0.3
/private/tmp/nix-build-python3.6-uncertainties-3.0.3.drv-0/uncertainties-3.0.3
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/i799qm7h2bs2699sccsx9y5gdfxpvacj-python3.6-uncertainties-3.0.3/lib
patching script interpreter paths in /nix/store/i799qm7h2bs2699sccsx9y5gdfxpvacj-python3.6-uncertainties-3.0.3
/nix/store/i799qm7h2bs2699sccsx9y5gdfxpvacj-python3.6-uncertainties-3.0.3
```
