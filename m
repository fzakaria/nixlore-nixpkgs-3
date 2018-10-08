From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python PyFilesystem `fs` should be updated from 0.5.4 to PyFilesystem 2
Date: Mon, 08 Oct 2018 05:21:57 +0000
Message-ID: <48034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48034
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The current `python3Packages.fs` is still currently set to 0.5.4. But this points to the `fs` package in https://pypi.org/project/fs/ which is no longer the same package. The Pypi `fs` package is now Pyfilesystem 2: https://github.com/PyFilesystem/pyfilesystem2

The API has changed and everything else.

So the `fs` package should be changed to the version 2 pyfilesystem. But the old `fs` package may require it's own alias if people are still using that version.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/python-packages.nix#L5578-L5608

@lovek323

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48034
