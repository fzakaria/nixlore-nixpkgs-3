From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.notebook: fix darwin build
Date: Mon, 19 Mar 2018 23:03:50 +0000
Message-ID: <37354.c374415188@nixpkgs.nixlore.dev>
In-Reply-To: <37354@nixpkgs.nixlore.dev>
References: <37354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37354#issuecomment-374415188
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37354&attempt_id=593f7abb-9b96-41b3-a90b-99ad0ddf67de)

Attempted: pythonPackages.notebook

Partial log (click to expand)
```
  Warning)
/nix/store/v8aydgcwjrfqiknjd0a00kcj9rsy72i1-python2.7-ipython_genutils-0.2.0/lib/python2.7/site-packages/ipython_genutils/tempdir.py:58: Warning: Implicitly cleaning up <ipython_genutils.tempdir.TemporaryDirectory object at 0x7fffe43eacd0>
  Warning)
/nix/store/v8aydgcwjrfqiknjd0a00kcj9rsy72i1-python2.7-ipython_genutils-0.2.0/lib/python2.7/site-packages/ipython_genutils/tempdir.py:58: Warning: Implicitly cleaning up <ipython_genutils.tempdir.TemporaryDirectory object at 0x7fffe43eaf50>
  Warning)
/nix/store/v8aydgcwjrfqiknjd0a00kcj9rsy72i1-python2.7-ipython_genutils-0.2.0/lib/python2.7/site-packages/ipython_genutils/tempdir.py:58: Warning: Implicitly cleaning up <ipython_genutils.tempdir.TemporaryDirectory object at 0x7fffe4574850>
  Warning)
/nix/store/v8aydgcwjrfqiknjd0a00kcj9rsy72i1-python2.7-ipython_genutils-0.2.0/lib/python2.7/site-packages/ipython_genutils/tempdir.py:58: Warning: Implicitly cleaning up <ipython_genutils.tempdir.TemporaryDirectory object at 0x7fffe4574f90>
  Warning)
/nix/store/m7962yiamlgm1gvj0lfy293n2qfw9p9b-python2.7-notebook-5.4.0
```
