From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.imageio: 1.6 -> 2.4.1
Date: Wed, 31 Oct 2018 12:01:20 +0000
Message-ID: <49147.c434660929@nixpkgs.nixlore.dev>
In-Reply-To: <49147@nixpkgs.nixlore.dev>
References: <49147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49147#issuecomment-434660929
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49147&attempt_id=da6fd0aa-da09-412e-8781-e21e75ffb33d)

Attempted: python36Packages.imageio

Partial log (click to expand)
```
    warnings.warn("%s%s" % (e, warn))

tests/test_pillow.py::test_png
  /nix/store/rbm37a199q06x786xvjh0kp2lid0vjcm-python3.6-imageio-2.4.1/lib/python3.6/site-packages/imageio/plugins/pillow.py:317: UserWarning: PIL PNG writer cannot produce interlaced images.
    warn("PIL PNG writer cannot produce interlaced images.")

-- Docs: https://docs.pytest.org/en/latest/warnings.html
======== 56 passed, 67 skipped, 3 xfailed, 5 warnings in 37.30 seconds =========
pytestcachePhase
/nix/store/rbm37a199q06x786xvjh0kp2lid0vjcm-python3.6-imageio-2.4.1
```
