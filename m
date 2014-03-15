From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildPythonPackage: Add option to not pass old-and-unmanageable.
Date: Sat, 15 Mar 2014 00:28:49 +0000
Message-ID: <1956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1956
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python packages using distutils as opposed to setuptools will fail at the install step due to `--old-and-unmanagable` flag.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1956
base-commit: 5f0f47994a86c4aba202f3fef56ceecccd623252
