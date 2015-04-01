From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python 2.7.9 urlopen error [SSL: CERTIFICATE_VERIFY_FAILED]
Date: Wed, 01 Apr 2015 16:00:26 +0000
Message-ID: <7124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7124
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on OSX with the latest unstable nixpkgs release.

I'm getting the following error from a python script build with the default nixpkgs python (using buildPythonPackage):
```
    error: <urlopen error [SSL: CERTIFICATE_VERIFY_FAILED] certificate verify failed (_ssl.c:581)>
```
How should I proceed to debug the issue? I guess changing to Python 2.7.8 (without SSL verification) would be a temporary fix, but I don't know how to change the default python version and cannot find a working documentation for it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7124
