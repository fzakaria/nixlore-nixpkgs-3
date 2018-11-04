From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.imageio: 1.6 -> 2.4.1
Date: Sun, 04 Nov 2018 17:31:51 +0000
Message-ID: <49147.c435689191@nixpkgs.nixlore.dev>
In-Reply-To: <49147@nixpkgs.nixlore.dev>
References: <49147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49147#issuecomment-435689191
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49147&attempt_id=87723124-0bf7-4c72-be91-c4ecfa7fd788)

Attempted: python2.pkgs.imageio, python3.pkgs.imageio

Partial log (click to expand)
```

tests/test_pillow.py::test_png
  /nix/store/m019mqrfs0xhbrrr5dpscm32gdk2fcdf-python3.6-imageio-2.4.1/lib/python3.6/site-packages/imageio/plugins/pillow.py:317: UserWarning: PIL PNG writer cannot produce interlaced images.
    warn("PIL PNG writer cannot produce interlaced images.")

-- Docs: https://docs.pytest.org/en/latest/warnings.html
======== 56 passed, 67 skipped, 3 xfailed, 5 warnings in 41.79 seconds =========
pytestcachePhase
/nix/store/mf4m78grgdf9ciz751i3x4h3giv8g4b7-python2.7-imageio-2.4.1
/nix/store/m019mqrfs0xhbrrr5dpscm32gdk2fcdf-python3.6-imageio-2.4.1
```
