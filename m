From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] WIP: pythonPackages.setuptools: 19.4 -> 19.6
Date: Wed, 27 Jan 2016 12:26:16 +0000
Message-ID: <12644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12644
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This updates setuptools to the latest version, 19.6.
There are some problems with this version, see https://bitbucket.org/pypa/setuptools/issues/490/upgrading-194-196-breaks-pyramid_mako 
and #12552, and therefore we won't upgrade yet.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12644
base-commit: e366168d2237b29f5107b47d628b6d40727337b5
