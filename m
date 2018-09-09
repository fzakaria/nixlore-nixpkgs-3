From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cozy: Disable on python2
Date: Sun, 09 Sep 2018 19:32:46 +0000
Message-ID: <46436.c419739185@nixpkgs.nixlore.dev>
In-Reply-To: <46436@nixpkgs.nixlore.dev>
References: <46436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46436#issuecomment-419739185
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46436&attempt_id=d4b816d4-3b71-4368-a07e-cfde21c22fde)

Attempted: python36Packages.cozy

The following builds were skipped because they don't evaluate on x86_64-linux: python27Packages.cozy

Partial log (click to expand)
```
  /nix/store/sdshrf7k7yyrd6cj08pk5rrjmsphasjs-python3.6-dictionaries-0.0.1
copying path '/nix/store/sdshrf7k7yyrd6cj08pk5rrjmsphasjs-python3.6-dictionaries-0.0.1' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/9g999yzd7566hmicradd3j8jlj3k8db0-igraph' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/pp3gny5i1mkkyyksdswj8fv1fvw2ck00-python3.6-ordered-set-3.0.1' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/ggdz4jdh94d5gix2n8gyznxql2h14l9m-python3.6-oset-0.1.3' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/iskr7plshhhpbpm2qarakb69bd12z3jk-python3.6-python-igraph-0.7.1.post6' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/5a8wn0vgi5bjdrchbxfz5c5pyvjlllsp-z3-4.7.1-lib' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/j2dpm5lxbyvc3a574pf1i5282fg2pygf-z3-4.7.1-python' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/d0jkkwv1f2bp5kz2d1n624gxkhmka4p9-python3.6-cozy-2.0a1' from 'https://nix-cache.s3.amazonaws.com'...
/nix/store/d0jkkwv1f2bp5kz2d1n624gxkhmka4p9-python3.6-cozy-2.0a1
```
