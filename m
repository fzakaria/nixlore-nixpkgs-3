From: "freeman42x" <freeman42x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Package_=E2=80=BAplayonlinux=E2=80=B9_fails_with_=E2=80=BAI?= =?utf-8?q?mportError:_No_module_named_wx=E2=80=B9?=
Date: Tue, 21 Apr 2020 07:10:01 +0000
Message-ID: <81447.c616996820@nixpkgs.nixlore.dev>
In-Reply-To: <81447@nixpkgs.nixlore.dev>
References: <81447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81447#issuecomment-616996820
X-GitHub-Login: freeman42x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried installing the different python packages for wx under python and none of them fixed the issue:

```nix
  myPythonPackages = pythonPackages: with pythonPackages; [
#     wxPython
#     wxPython30
    wxPython_4_0
  ]
```
