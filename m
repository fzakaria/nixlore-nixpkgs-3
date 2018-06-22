From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python package set: major updates
Date: Fri, 22 Jun 2018 12:30:48 +0000
Message-ID: <41894.c399426565@nixpkgs.nixlore.dev>
In-Reply-To: <41894@nixpkgs.nixlore.dev>
References: <41894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41894#issuecomment-399426565
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41894&attempt_id=57232daf-4553-49cf-9fe4-2e60a19fa249)

Attempted: jrnl, pirate-get, python

Partial log (click to expand)
```

testing/cffi0/test_verify2.py::test_win32_calling_convention_3
  /build/cffi-1.11.5/cffi/vengine_cpy.py:192: UserWarning: reimporting '_cffi__x9fa41792x2de1b2d5' might overwrite older definitions
    % (self.verifier.get_module_name()))

-- Docs: http://doc.pytest.org/en/latest/warnings.html
===== 1869 passed, 100 skipped, 4 xfailed, 201 warnings in 2393.22 seconds =====
/nix/store/d8zf7jjg3jnizh6swjwd30mcfi7vsxyz-jrnl-1.9.8
/nix/store/a8kigkvdr2w3h8xsl9cjw0byg2p3jnnx-pirate-get-0.3.1
/nix/store/fh8z4sniyv18b4jf32f3gnn862bvwc3f-python-2.7.15
```
