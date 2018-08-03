From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] *diag: use python3 and toPythonApplication
Date: Fri, 03 Aug 2018 15:59:17 +0000
Message-ID: <44408.c410298401@nixpkgs.nixlore.dev>
In-Reply-To: <44408@nixpkgs.nixlore.dev>
References: <44408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44408#issuecomment-410298401
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44408&attempt_id=cbdab948-f21e-4736-af7e-ca24eda3a164)

Attempted: python2.pkgs.actdiag, python3.pkgs.actdiag

Partial log (click to expand)
```
test_width_option (test_rst_directives.TestRstDirectives) ... /nix/store/w993i6pqb3ydp2jrb2nrzdxa7hihp8rl-python3.6-blockdiag-1.5.3/lib/python3.6/site-packages/blockdiag/imagedraw/svg.py:313: ResourceWarning: unclosed file <_io.BufferedWriter name='/build/tmpxk5z3k8v/actdiag-a6cb0f22b16772ccfb1184bfbca7303f568813e2.svg'>
  open(self.filename, 'wb').write(image.encode('utf-8'))
ok

----------------------------------------------------------------------
Ran 46 tests in 1.415s

OK (skipped=3)
/nix/store/q6737ijy8q25dzzrr89mvwllg3p0mq7r-python2.7-actdiag-0.5.4
/nix/store/9afwxqphrnywvzchd6zab7m0gbwks6w0-python3.6-actdiag-0.5.4
```
