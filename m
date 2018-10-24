From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.ftfy: 4.4.3 -> 5.3.0
Date: Wed, 24 Oct 2018 15:50:31 +0000
Message-ID: <49033.c432714864@nixpkgs.nixlore.dev>
In-Reply-To: <49033@nixpkgs.nixlore.dev>
References: <49033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49033#issuecomment-432714864
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49033&attempt_id=3d18a654-fca2-4ab8-a40e-f589e1dd0092)

Attempted: python36Packages.ftfy

Partial log (click to expand)
```
  The script ftfy is installed in '/nix/store/9q7diyv8wmqkicr6n8sgl35rk03vzxy3-python3.6-ftfy-5.3.0/bin' which is not on PATH.
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed ftfy-5.3.0
/private/tmp/nix-build-python3.6-ftfy-5.3.0.drv-0/ftfy-5.3.0
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/9q7diyv8wmqkicr6n8sgl35rk03vzxy3-python3.6-ftfy-5.3.0/lib  /nix/store/9q7diyv8wmqkicr6n8sgl35rk03vzxy3-python3.6-ftfy-5.3.0/bin
patching script interpreter paths in /nix/store/9q7diyv8wmqkicr6n8sgl35rk03vzxy3-python3.6-ftfy-5.3.0
wrapping `/nix/store/9q7diyv8wmqkicr6n8sgl35rk03vzxy3-python3.6-ftfy-5.3.0/bin/ftfy'...
/nix/store/9q7diyv8wmqkicr6n8sgl35rk03vzxy3-python3.6-ftfy-5.3.0
```
