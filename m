From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Keras: fix build by updating expected dependencies.
Date: Mon, 03 Sep 2018 18:26:14 +0000
Message-ID: <45992.c418173591@nixpkgs.nixlore.dev>
In-Reply-To: <45992@nixpkgs.nixlore.dev>
References: <45992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45992#issuecomment-418173591
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45992&attempt_id=9420631c-a790-4fd2-8e20-54abe5852b71)

Attempted: python3.pkgs.Keras

Partial log (click to expand)
```
Requirement already satisfied: keras-applications==1.0.5 in /nix/store/zd3f802mvkvnwpc3kgphmm9087509wkq-python3.6-Keras_Applications-1.0.5/lib/python3.6/site-packages (from Keras==2.2.2) (1.0.5)
Requirement already satisfied: h5py in /nix/store/ycs37r6p6qj7aiwmpbrdjdjxz4xpc06j-python3.6-h5py-2.8.0/lib/python3.6/site-packages (from Keras==2.2.2) (2.8.0)
Installing collected packages: Keras
Successfully installed Keras-2.2.2
/private/tmp/nix-build-python3.6-Keras-2.2.2.drv-0/Keras-2.2.2
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/cml6a6rm0hlhqd5qa1c3kf47k47gy3cn-python3.6-Keras-2.2.2/lib
patching script interpreter paths in /nix/store/cml6a6rm0hlhqd5qa1c3kf47k47gy3cn-python3.6-Keras-2.2.2
/nix/store/cml6a6rm0hlhqd5qa1c3kf47k47gy3cn-python3.6-Keras-2.2.2
```
