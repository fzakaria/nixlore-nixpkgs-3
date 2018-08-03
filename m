From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] *diag: use python3 and toPythonApplication
Date: Fri, 03 Aug 2018 15:54:34 +0000
Message-ID: <44408.c410296948@nixpkgs.nixlore.dev>
In-Reply-To: <44408@nixpkgs.nixlore.dev>
References: <44408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44408#issuecomment-410296948
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44408&attempt_id=0249cf9c-1d7b-4617-9a7b-c6471d14b76a)

Attempted: actdiag

Partial log (click to expand)
```
test_setup_with_args (test_rst_directives.TestRstDirectives) ... ok
test_width_option (test_rst_directives.TestRstDirectives) ... /nix/store/w993i6pqb3ydp2jrb2nrzdxa7hihp8rl-python3.6-blockdiag-1.5.3/lib/python3.6/site-packages/blockdiag/imagedraw/svg.py:313: ResourceWarning: unclosed file <_io.BufferedWriter name='/build/tmpyesm5b5f/actdiag-de16454128945bc141191863f350781abad4f3c0.svg'>
  open(self.filename, 'wb').write(image.encode('utf-8'))
ok

----------------------------------------------------------------------
Ran 46 tests in 0.818s

OK (skipped=3)
/nix/store/9afwxqphrnywvzchd6zab7m0gbwks6w0-python3.6-actdiag-0.5.4
```
