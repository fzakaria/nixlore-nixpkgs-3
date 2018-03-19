From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.notebook: fix darwin build
Date: Mon, 19 Mar 2018 23:02:05 +0000
Message-ID: <37354.c374414686@nixpkgs.nixlore.dev>
In-Reply-To: <37354@nixpkgs.nixlore.dev>
References: <37354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37354#issuecomment-374414686
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37354&attempt_id=eff9c507-fd57-49f4-b558-e4976c98f94b)

Attempted: pythonPackages.notebook

Partial log (click to expand)
```
  Warning)
/nix/store/gj0c7739zmjlbi9rg8s7fm8wwhn9kciy-python2.7-ipython_genutils-0.2.0/lib/python2.7/site-packages/ipython_genutils/tempdir.py:58: Warning: Implicitly cleaning up <ipython_genutils.tempdir.TemporaryDirectory object at 0x10fc5ca90>
  Warning)
/nix/store/gj0c7739zmjlbi9rg8s7fm8wwhn9kciy-python2.7-ipython_genutils-0.2.0/lib/python2.7/site-packages/ipython_genutils/tempdir.py:58: Warning: Implicitly cleaning up <ipython_genutils.tempdir.TemporaryDirectory object at 0x10fc5cdd0>
  Warning)
/nix/store/gj0c7739zmjlbi9rg8s7fm8wwhn9kciy-python2.7-ipython_genutils-0.2.0/lib/python2.7/site-packages/ipython_genutils/tempdir.py:58: Warning: Implicitly cleaning up <ipython_genutils.tempdir.TemporaryDirectory object at 0x10fc5cf10>
  Warning)
/nix/store/gj0c7739zmjlbi9rg8s7fm8wwhn9kciy-python2.7-ipython_genutils-0.2.0/lib/python2.7/site-packages/ipython_genutils/tempdir.py:58: Warning: Implicitly cleaning up <ipython_genutils.tempdir.TemporaryDirectory object at 0x10fc5c310>
  Warning)
/nix/store/9q78b4dji653hv8cqn6ra5ryhsa13s1j-python2.7-notebook-5.4.0
```
