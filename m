From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: don't test the downgraded R
Date: Wed, 28 Nov 2018 23:50:18 +0000
Message-ID: <51192.c442650944@nixpkgs.nixlore.dev>
In-Reply-To: <51192@nixpkgs.nixlore.dev>
References: <51192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51192#issuecomment-442650944
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51192&attempt_id=caa88c4b-f9b6-413b-a26a-0589a0241707)

Attempted: sage

Partial log (click to expand)
```
build/cythonized/sage/matrix/matrix0.c:6243:7: note: '__pyx_v_row' was declared here
   int __pyx_v_row;
       ^~~~~~~~~~~
building of '/nix/store/2xjfh4mw19g0fqh7zhc92w5iq537pq4b-python2.7-sagelib-8.3.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/frcxa7mb98dc4y38a0r6vfnd61hbyryf-python-2.7.15-env.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/55314msh7jryxbs7s2l9kacbv5yprxwd-sage-env.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/skm746xq0vxzwvk22qndgnih4c8ds2bn-sage-with-env-8.3.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/jpm2v3lwackzs6r20592dkcamn7llycd-sage-tests-8.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2hqf6n11dkn2yzby8mbfq293f9nx6bp0-sage-8.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/2hqf6n11dkn2yzby8mbfq293f9nx6bp0-sage-8.3.drv' failed
```
