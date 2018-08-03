From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] *diag: use python3 and toPythonApplication
Date: Fri, 03 Aug 2018 15:41:26 +0000
Message-ID: <44408.c410293147@nixpkgs.nixlore.dev>
In-Reply-To: <44408@nixpkgs.nixlore.dev>
References: <44408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44408#issuecomment-410293147
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44408&attempt_id=c68df09c-4204-4c60-8300-9f218a1f1de1)

Attempted: actdiag

Partial log (click to expand)
```
test_setup_with_args (test_rst_directives.TestRstDirectives) ... ok
test_width_option (test_rst_directives.TestRstDirectives) ... /nix/store/xyjfw6sjyrgb8d347f0vrdqgddp15vxd-python3.6-blockdiag-1.5.3/lib/python3.6/site-packages/blockdiag/imagedraw/svg.py:313: ResourceWarning: unclosed file <_io.BufferedWriter name='/build/tmphf0vm6kt/actdiag-9eb410289283c5a7ae84ccc2e826711aada62af3.svg'>
  open(self.filename, 'wb').write(image.encode('utf-8'))
ok

----------------------------------------------------------------------
Ran 46 tests in 4.365s

OK (skipped=3)
/nix/store/zmaf4jl94dfkrpy40ikald6r688irr09-actdiag-0.5.4
```
