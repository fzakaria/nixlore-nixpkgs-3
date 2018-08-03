From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] *diag: use python3 and toPythonApplication
Date: Fri, 03 Aug 2018 15:54:40 +0000
Message-ID: <44408.c410296972@nixpkgs.nixlore.dev>
In-Reply-To: <44408@nixpkgs.nixlore.dev>
References: <44408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44408#issuecomment-410296972
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44408&attempt_id=df987f85-a3eb-4399-bf5c-4353867c0642)

Attempted: actdiag

Partial log (click to expand)
```
test_setup_with_args (test_rst_directives.TestRstDirectives) ... ok
test_width_option (test_rst_directives.TestRstDirectives) ... /nix/store/xyjfw6sjyrgb8d347f0vrdqgddp15vxd-python3.6-blockdiag-1.5.3/lib/python3.6/site-packages/blockdiag/imagedraw/svg.py:313: ResourceWarning: unclosed file <_io.BufferedWriter name='/build/tmpz_c_2w3n/actdiag-e23aaa2801d3b85a46ac9ec35d87252db9e27570.svg'>
  open(self.filename, 'wb').write(image.encode('utf-8'))
ok

----------------------------------------------------------------------
Ran 46 tests in 4.315s

OK (skipped=3)
/nix/store/9kpb63gg79lg0shr2v8rsflf220bgkb3-python3.6-actdiag-0.5.4
```
