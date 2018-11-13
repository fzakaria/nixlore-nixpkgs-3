From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scikitlearn: 0.19.2 -> 0.20.0
Date: Tue, 13 Nov 2018 13:32:20 +0000
Message-ID: <50266.c438266736@nixpkgs.nixlore.dev>
In-Reply-To: <50266@nixpkgs.nixlore.dev>
References: <50266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50266#issuecomment-438266736
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50266&attempt_id=a74a17b4-4466-4099-a4ed-57020a288ee2)

Attempted: python27Packages.scikitlearn, python36Packages.scikitlearn

Partial log (click to expand)
```
shrinking /nix/store/x4zl2ld2z7q21bl47nm709hcrhaflyr7-python2.7-scikit-learn-0.20.0/lib/python2.7/site-packages/sklearn/utils/seq_dataset.so
shrinking /nix/store/x4zl2ld2z7q21bl47nm709hcrhaflyr7-python2.7-scikit-learn-0.20.0/lib/python2.7/site-packages/sklearn/utils/sparsefuncs_fast.so
shrinking /nix/store/x4zl2ld2z7q21bl47nm709hcrhaflyr7-python2.7-scikit-learn-0.20.0/lib/python2.7/site-packages/sklearn/utils/weight_vector.so
shrinking /nix/store/x4zl2ld2z7q21bl47nm709hcrhaflyr7-python2.7-scikit-learn-0.20.0/lib/python2.7/site-packages/sklearn/_isotonic.so
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x4zl2ld2z7q21bl47nm709hcrhaflyr7-python2.7-scikit-learn-0.20.0/lib
patching script interpreter paths in /nix/store/x4zl2ld2z7q21bl47nm709hcrhaflyr7-python2.7-scikit-learn-0.20.0
checking for references to /build in /nix/store/x4zl2ld2z7q21bl47nm709hcrhaflyr7-python2.7-scikit-learn-0.20.0...
/nix/store/x4zl2ld2z7q21bl47nm709hcrhaflyr7-python2.7-scikit-learn-0.20.0
/nix/store/jl4gy59d8ay967hnkqgl3vqdk37ip7v7-python3.6-scikit-learn-0.20.0
```
