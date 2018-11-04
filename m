From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.imageio: 1.6 -> 2.4.1
Date: Sun, 04 Nov 2018 17:30:57 +0000
Message-ID: <49147.c435689114@nixpkgs.nixlore.dev>
In-Reply-To: <49147@nixpkgs.nixlore.dev>
References: <49147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49147#issuecomment-435689114
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49147&attempt_id=c62fced9-ad7d-4d2e-8c9e-aa22c510c90c)

Attempted: python2.pkgs.imageio, python3.pkgs.imageio

Partial log (click to expand)
```

tests/test_pillow.py::test_png
  /nix/store/hgv4vl4l2m81d4wx1pw7jcrmfjx0h3jx-python2.7-imageio-2.4.1/lib/python2.7/site-packages/imageio/plugins/pillow.py:317: UserWarning: PIL PNG writer cannot produce interlaced images.
    warn("PIL PNG writer cannot produce interlaced images.")

-- Docs: https://docs.pytest.org/en/latest/warnings.html
======== 56 passed, 67 skipped, 3 xfailed, 5 warnings in 35.68 seconds =========
pytestcachePhase
/nix/store/hgv4vl4l2m81d4wx1pw7jcrmfjx0h3jx-python2.7-imageio-2.4.1
/nix/store/5w6p7s9xvrd8akk3z40bbqwasfhqamv2-python3.6-imageio-2.4.1
```
