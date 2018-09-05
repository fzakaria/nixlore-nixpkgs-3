From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.tflearn: 0.2.1 -> 0.3.2
Date: Wed, 05 Sep 2018 16:33:30 +0000
Message-ID: <46102.c418796271@nixpkgs.nixlore.dev>
In-Reply-To: <46102@nixpkgs.nixlore.dev>
References: <46102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46102#issuecomment-418796271
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46102&attempt_id=4220db46-369e-4241-a06a-3e9408182666)

Attempted: python3Packages.tflearn

The following builds were skipped because they don't evaluate on x86_64-darwin: pythonPackages.tflearn

Partial log (click to expand)
```
Requirement already satisfied: six in /nix/store/lzq4ax4glj09dvnipwslav7fxvggcq4s-python3.6-six-1.11.0/lib/python3.6/site-packages (from tflearn==0.3.2) (1.11.0)
Requirement already satisfied: Pillow in /nix/store/h05xl4rhvn5sgy70qc8l53dlb063nsxa-python3.6-Pillow-5.2.0/lib/python3.6/site-packages (from tflearn==0.3.2) (5.2.0)
Installing collected packages: tflearn
Successfully installed tflearn-0.3.2
/private/tmp/nix-build-python3.6-tflearn-0.3.2.drv-0/tflearn-0.3.2
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/83qsm6b43brr17cgc2nd5i98cyz7b7rm-python3.6-tflearn-0.3.2/lib
patching script interpreter paths in /nix/store/83qsm6b43brr17cgc2nd5i98cyz7b7rm-python3.6-tflearn-0.3.2
/nix/store/83qsm6b43brr17cgc2nd5i98cyz7b7rm-python3.6-tflearn-0.3.2
```
