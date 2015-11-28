From: "gcerar" <gcerar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cffi under virtualenv fails to compile
Date: Sat, 28 Nov 2015 19:45:50 +0000
Message-ID: <11330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11330
X-GitHub-Login: gcerar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cffi (one of dependencies of bcrypt) raises error when compiled under virtualenv. Tried py27, py34 (as virtualenv & python3.4 -m venv). Success only with pypy.

`distutils.errors.DistutilsError: Setup script exited with error: command 'gcc' failed with exit status 1`

Here is [complete log](https://github.com/NixOS/nixpkgs/files/46412/pip_bcrypt_error.txt)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11330
