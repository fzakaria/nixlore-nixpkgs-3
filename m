From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.uarray: init at 0.4
Date: Tue, 27 Nov 2018 16:29:19 +0000
Message-ID: <51080.c442123772@nixpkgs.nixlore.dev>
In-Reply-To: <51080@nixpkgs.nixlore.dev>
References: <51080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51080#issuecomment-442123772
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51080&attempt_id=81c91c43-0675-4dd7-8e95-938fa776cdd2)

Attempted: python2.pkgs.astunparse, python3.pkgs.astunparse, python2.pkgs.nbval, python3.pkgs.nbval, python2.pkgs.multiset, python3.pkgs.multiset, python2.pkgs.matchpy, python3.pkgs.matchpy, python2.pkgs.hopcroftkarp, python3.pkgs.hopcroftkarp

The following builds were skipped because they don't evaluate on x86_64-darwin: python2.pkgs.uarray, python3.pkgs.uarray

Partial log (click to expand)
```
cannot build derivation '/nix/store/pnsc77hhig586518j8z0dn4gllszpf5s-python2.7-jupyter_core-4.4.0.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/80al7fzc05nrs60v67563wrvv6ia2v2w-python3.7-jupyter_client-5.2.3.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/ppw0a9imk4k8xh723bxz90mpxhgka5i9-python3.7-nbformat-4.4.0.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/5rd0iz3hmmg7gxvx2i1hnyp36h3xn5c7-python2.7-jupyter_client-5.2.3.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/h4rgk0capbq8hiilm65wp5vgrjn3h642-python2.7-nbformat-4.4.0.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/n438867krdgkisiislfhfp5xg91fwi83-python3.7-ipykernel-5.1.0.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/jh3zi6daq6gx1q7ddcz8g13i6jf7zlrh-python2.7-ipykernel-4.10.0.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/s2dmmd1d9h710l4yj7dg8ghq1pxmvyxs-python3.7-nbval-0.9.1.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/9kg6vj4cljwmyar6y7aw0i4vvh8czq4z-python2.7-nbval-0.9.1.drv': 13 dependencies couldn't be built
error: build of '/nix/store/2rz7iz8l31i9r6r2kqjw2q9s3izzi7i9-python3.7-astunparse-1.6.1.drv', '/nix/store/9kg6vj4cljwmyar6y7aw0i4vvh8czq4z-python2.7-nbval-0.9.1.drv', '/nix/store/b796q1k5lci68c9587ih6hzlvw8dz82x-python2.7-matchpy-0.4.6.drv', '/nix/store/db1njqpl4llz29idixgz15fk9lsyhiq4-python2.7-multiset-2.1.1.drv', '/nix/store/dlqb5w7b2bzvv58s6bwlp3awfp08igyp-python2.7-hopcroftkarp-1.2.4.drv', '/nix/store/gjwxjghppk9vfpvirkahlfcg0r4sh7q4-python3.7-multiset-2.1.1.drv', '/nix/store/nbzrysww29f6k1rm0f6r7h84i0yfhq3z-python2.7-astunparse-1.6.1.drv', '/nix/store/s2dmmd1d9h710l4yj7dg8ghq1pxmvyxs-python3.7-nbval-0.9.1.drv', '/nix/store/vi7kbb8iapiihlhg3kb711jnabw0jbb5-python3.7-hopcroftkarp-1.2.4.drv', '/nix/store/x2d2xq6r4x4hz408c71kmaclb6syzmra-python3.7-matchpy-0.4.6.drv' failed
```
