From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] *diag: use python3 and toPythonApplication
Date: Fri, 03 Aug 2018 15:58:53 +0000
Message-ID: <44408.c410298273@nixpkgs.nixlore.dev>
In-Reply-To: <44408@nixpkgs.nixlore.dev>
References: <44408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44408#issuecomment-410298273
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44408&attempt_id=a83da156-b445-45a8-801d-21265aed6b50)

Attempted: python2.pkgs.actdiag, python3.pkgs.actdiag

Partial log (click to expand)
```
test_setup_noviewbox_is_true (test_rst_directives.TestRstDirectives) ... ok
test_setup_with_args (test_rst_directives.TestRstDirectives) ... ok
test_width_option (test_rst_directives.TestRstDirectives) ... ok

----------------------------------------------------------------------
Ran 46 tests in 3.724s

OK (skipped=3)
/nix/store/bsgz3w11frfgpkmmxsw0450cckigkpxm-python2.7-actdiag-0.5.4
/nix/store/9kpb63gg79lg0shr2v8rsflf220bgkb3-python3.6-actdiag-0.5.4
```
