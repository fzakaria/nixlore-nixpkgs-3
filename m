From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Move namePrefix="" python packages out of python-packges.nix
Date: Wed, 31 Jul 2013 11:36:19 +0000
Message-ID: <794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/794
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't make sense to build tools/applications with three different
python interpreter versions, so move them out of python modules list.

Also reverts 53ffc6e0ef395a2bd7651423d9783ad8184be1d0.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/794
base-commit: ef659fa8c0cb1b36c7f267e64d472ee28b4a67ab
