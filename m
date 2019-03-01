From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pythonPackages.wxPython: doesn't build on master
Date: Fri, 01 Mar 2019 10:00:56 +0000
Message-ID: <56569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56569
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The package doesn't build.

### Steps to reproduce

Run

```
$ nix-build -A pythonPackages.wxPython
```

and observe build failure.

## Technical details

nixpkgs @ 3944fa41a05f5334ec1f9d5405bfab863b9ba6f2

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56569
