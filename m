From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python36Packages.qtawesome: 0.5.1 -> 0.5.2
Date: Sun, 18 Nov 2018 16:08:53 +0000
Message-ID: <50603.c439704088@nixpkgs.nixlore.dev>
In-Reply-To: <50603@nixpkgs.nixlore.dev>
References: <50603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50603#issuecomment-439704088
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50603&attempt_id=1913a933-9492-453a-8f1f-c2e76bc04b01)

Attempted: python36Packages.qtawesome

Partial log (click to expand)
```
writing manifest file 'QtAwesome.egg-info/SOURCES.txt'
running build_ext
/nix/store/sk6rpjclkcqkfa037qwkfa6kligplax1-python3.6-QtPy-1.5.2/lib/python3.6/site-packages/qtpy/__init__.py:211: RuntimeWarning: Selected binding "pyqt5" could not be found, using "pyside"
  'using "{}"'.format(initial_api, API), RuntimeWarning)

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/6nid78qnlxc3k5f3zib9l235jhhbh7v8-python3.6-QtAwesome-0.5.2
```
