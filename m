From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.ipyparallel: 6.2.2 -> 6.2.3
Date: Wed, 24 Oct 2018 13:57:02 +0000
Message-ID: <49013.c432667630@nixpkgs.nixlore.dev>
In-Reply-To: <49013@nixpkgs.nixlore.dev>
References: <49013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49013#issuecomment-432667630
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49013&attempt_id=82c58ce2-3e0c-4a87-b661-ee8408f350c8)

Attempted: python36Packages.ipyparallel

Partial log (click to expand)
```
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed ipyparallel-6.2.3
/private/tmp/nix-build-python3.6-ipyparallel-6.2.3.drv-0/ipyparallel-6.2.3
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/7v53dqhfyigx7scwsf9svpib3lfpr6af-python3.6-ipyparallel-6.2.3/lib  /nix/store/7v53dqhfyigx7scwsf9svpib3lfpr6af-python3.6-ipyparallel-6.2.3/bin
patching script interpreter paths in /nix/store/7v53dqhfyigx7scwsf9svpib3lfpr6af-python3.6-ipyparallel-6.2.3
wrapping `/nix/store/7v53dqhfyigx7scwsf9svpib3lfpr6af-python3.6-ipyparallel-6.2.3/bin/ipcluster'...
wrapping `/nix/store/7v53dqhfyigx7scwsf9svpib3lfpr6af-python3.6-ipyparallel-6.2.3/bin/ipcontroller'...
wrapping `/nix/store/7v53dqhfyigx7scwsf9svpib3lfpr6af-python3.6-ipyparallel-6.2.3/bin/ipengine'...
```
