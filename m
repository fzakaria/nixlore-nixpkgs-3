From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.imageio: 1.6 -> 2.4.1
Date: Fri, 02 Nov 2018 14:24:24 +0000
Message-ID: <49147.c435396592@nixpkgs.nixlore.dev>
In-Reply-To: <49147@nixpkgs.nixlore.dev>
References: <49147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49147#issuecomment-435396592
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49147&attempt_id=a744fd0a-f137-4b9e-8c62-dd049ad9d449)

Attempted: python36Packages.imageio

Partial log (click to expand)
```
    warnings.warn("%s%s" % (e, warn))

tests/test_pillow.py::test_png
  /nix/store/m019mqrfs0xhbrrr5dpscm32gdk2fcdf-python3.6-imageio-2.4.1/lib/python3.6/site-packages/imageio/plugins/pillow.py:317: UserWarning: PIL PNG writer cannot produce interlaced images.
    warn("PIL PNG writer cannot produce interlaced images.")

-- Docs: https://docs.pytest.org/en/latest/warnings.html
======== 56 passed, 67 skipped, 3 xfailed, 5 warnings in 25.96 seconds =========
pytestcachePhase
/nix/store/m019mqrfs0xhbrrr5dpscm32gdk2fcdf-python3.6-imageio-2.4.1
```
