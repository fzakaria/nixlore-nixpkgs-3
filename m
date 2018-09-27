From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arb: 2.14.0 -> 2.15.0
Date: Thu, 27 Sep 2018 13:33:49 +0000
Message-ID: <47317.c425094183@nixpkgs.nixlore.dev>
In-Reply-To: <47317@nixpkgs.nixlore.dev>
References: <47317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47317#issuecomment-425094183
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47317&attempt_id=0218625a-9764-4a56-8323-75272d4c5f56)

Attempted: sage

Partial log (click to expand)
```
build/cythonized/sage/matrix/matrix0.c:6243:7: note: '__pyx_v_row' was declared here
   int __pyx_v_row;
       ^~~~~~~~~~~
building of '/nix/store/4k3pr3nyznxryrjld66b7h6jwz5359qn-python2.7-sagelib-8.3.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/fmdn2gnyx36nr6rz08x6lbc7bdh8z2va-python-2.7.15-env.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5qwmrxz6kw68z14gdgwcg309g99mggbn-sage-env.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/nnsfh50qgkqn40np41i9y0pnddhf57n8-sage-with-env-8.3.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/q0kwvxsmvqz2727nzmjhw2hmvxpdvwws-sage-8.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/43d1hs0ap9yabm6y0r9pcs27jv88c2cw-sage-wrapper-8.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/43d1hs0ap9yabm6y0r9pcs27jv88c2cw-sage-wrapper-8.3.drv' failed
```
