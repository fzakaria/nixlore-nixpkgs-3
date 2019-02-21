From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Darwin: add support for `C.UTF-8`
Date: Thu, 21 Feb 2019 07:12:29 +0000
Message-ID: <56128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56128
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Recently support for `C.UTF-8` was added to the Linux stdenv. Now we need this also in Darwin.

When that's done, we can simply a lot of calls to `buildPythonPackage` https://github.com/NixOS/nixpkgs/pull/55826.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56128
