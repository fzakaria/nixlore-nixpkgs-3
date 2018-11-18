From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python36Packages.qtawesome: 0.5.1 -> 0.5.2
Date: Sun, 18 Nov 2018 16:08:36 +0000
Message-ID: <50603.c439704070@nixpkgs.nixlore.dev>
In-Reply-To: <50603@nixpkgs.nixlore.dev>
References: <50603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50603#issuecomment-439704070
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50603&attempt_id=547f0c1e-50fd-4772-9905-535d1e68a6b2)

Attempted: python36Packages.qtawesome

Partial log (click to expand)
```
writing manifest file 'QtAwesome.egg-info/SOURCES.txt'
running build_ext
/nix/store/0ij5mxvjwc09zss9liyi7mbrdy77dvqy-python3.6-QtPy-1.5.2/lib/python3.6/site-packages/qtpy/__init__.py:211: RuntimeWarning: Selected binding "pyqt5" could not be found, using "pyside"
  'using "{}"'.format(initial_api, API), RuntimeWarning)

----------------------------------------------------------------------
Ran 0 tests in 0.001s

OK
/nix/store/hva7s8cax6d3lwvq0hfwgnxs4z39v4li-python3.6-QtAwesome-0.5.2
```
