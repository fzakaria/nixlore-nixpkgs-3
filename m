From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.imageio: 1.6 -> 2.4.1
Date: Sun, 04 Nov 2018 14:02:36 +0000
Message-ID: <49147.c435672303@nixpkgs.nixlore.dev>
In-Reply-To: <49147@nixpkgs.nixlore.dev>
References: <49147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49147#issuecomment-435672303
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49147&attempt_id=b834b155-b36f-4efe-829b-fec5b488f6d5)

Attempted: python2.pkgs.imageio, python3.pkgs.imageio

Partial log (click to expand)
```
    warnings.warn("%s%s" % (e, warn))

tests/test_pillow.py::test_png
  /nix/store/5w6p7s9xvrd8akk3z40bbqwasfhqamv2-python3.6-imageio-2.4.1/lib/python3.6/site-packages/imageio/plugins/pillow.py:317: UserWarning: PIL PNG writer cannot produce interlaced images.
    warn("PIL PNG writer cannot produce interlaced images.")

-- Docs: https://docs.pytest.org/en/latest/warnings.html
======== 56 passed, 67 skipped, 3 xfailed, 5 warnings in 37.25 seconds =========
pytestcachePhase
error: build of '/nix/store/wl2y9g8vv65c2mkp0cdkyhq7qq4k4bhx-python2.7-imageio-2.4.1.drv' failed
```
