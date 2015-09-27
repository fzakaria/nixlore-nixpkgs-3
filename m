From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python-packages: elpy 1.0.1 -> 1.9.0
Date: Sun, 27 Sep 2015 16:35:45 +0000
Message-ID: <10096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10096
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds ok:

``` sh
# tony at corellia in ~/repo/perso/nixpkgs on git:python-packages-update-elpy x [18:19:34]
$ nix-build -A python34Packages.elpy
/nix/store/fnc8iclbd9mfnh3n45maj57zvplwzfph-python3.4-elpy-1.9.0

# tony at corellia in ~/repo/perso/nixpkgs on git:python-packages-update-elpy x [18:19:37]
$ tree result
result
├── lib
│   └── python3.4
│       └── site-packages
│           ├── elpy
│           │   ├── auto_pep8.py
│           │   ├── compat.py
│           │   ├── impmagic.py
│           │   ├── __init__.py
│           │   ├── jedibackend.py
│           │   ├── __main__.py
│           │   ├── __pycache__
│           │   │   ├── auto_pep8.cpython-34.pyc
│           │   │   ├── compat.cpython-34.pyc
│           │   │   ├── impmagic.cpython-34.pyc
│           │   │   ├── __init__.cpython-34.pyc
│           │   │   ├── jedibackend.cpython-34.pyc
│           │   │   ├── __main__.cpython-34.pyc
│           │   │   ├── pydocutils.cpython-34.pyc
│           │   │   ├── refactor.cpython-34.pyc
│           │   │   ├── ropebackend.cpython-34.pyc
│           │   │   ├── rpc.cpython-34.pyc
│           │   │   └── server.cpython-34.pyc
│           │   ├── pydocutils.py
│           │   ├── refactor.py
│           │   ├── ropebackend.py
│           │   ├── rpc.py
│           │   ├── server.py
│           │   └── tests
│           │       ├── compat.py
│           │       ├── __init__.py
│           │       ├── __pycache__
│           │       │   ├── compat.cpython-34.pyc
│           │       │   ├── __init__.cpython-34.pyc
│           │       │   ├── support.cpython-34.pyc
│           │       │   ├── test_auto_pep8.cpython-34.pyc
│           │       │   ├── test_impmagic.cpython-34.pyc
│           │       │   ├── test_jedibackend.cpython-34.pyc
│           │       │   ├── test_pydocutils.cpython-34.pyc
│           │       │   ├── test_refactor.cpython-34.pyc
│           │       │   ├── test_ropebackend.cpython-34.pyc
│           │       │   ├── test_rpc.cpython-34.pyc
│           │       │   ├── test_server.cpython-34.pyc
│           │       │   └── test_support.cpython-34.pyc
│           │       ├── support.py
│           │       ├── test_auto_pep8.py
│           │       ├── test_impmagic.py
│           │       ├── test_jedibackend.py
│           │       ├── test_pydocutils.py
│           │       ├── test_refactor.py
│           │       ├── test_ropebackend.py
│           │       ├── test_rpc.py
│           │       ├── test_server.py
│           │       └── test_support.py
│           ├── elpy-1.9.0-py3.4.egg-info
│           │   ├── dependency_links.txt
│           │   ├── PKG-INFO
│           │   ├── requires.txt
│           │   ├── SOURCES.txt
│           │   └── top_level.txt
│           └── python3.4-elpy-1.9.0-nix-python-propagated-native-build-inputs.pth
└── nix-support
└── propagated-native-build-inputs

9 directories, 53 files
```

Related to #10043 for compatibility.

Cheers,

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10096
base-commit: 6070cd09fc8382528788e86d44537a7d9ccdd9f1
