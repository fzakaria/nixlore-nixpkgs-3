From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.qtawesome: 0.4.4 -> 0.5.1
Date: Wed, 24 Oct 2018 07:22:05 +0000
Message-ID: <48964.c432542486@nixpkgs.nixlore.dev>
In-Reply-To: <48964@nixpkgs.nixlore.dev>
References: <48964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48964#issuecomment-432542486
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48964&attempt_id=7b34e7a2-1d7d-4eca-8d99-ea6bcb0aea45)

Attempted: python36Packages.qtawesome

Partial log (click to expand)
```
writing manifest file 'QtAwesome.egg-info/SOURCES.txt'
running build_ext
/nix/store/i9z8870rdw9vk963jjv4cjq5gr051jgh-python3.6-QtPy-1.4.2/lib/python3.6/site-packages/qtpy/__init__.py:181: RuntimeWarning: Selected binding "pyqt5" could not be found, using "pyside"
  'using "{}"'.format(initial_api, API), RuntimeWarning)

----------------------------------------------------------------------
Ran 0 tests in 0.001s

OK
/nix/store/86mdcv4wdf3923x9aj0kl408v4lclrp8-python3.6-QtAwesome-0.5.1
```
