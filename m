From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.setuptools: vendors importlib-metadata, packaging, tomli, ...
Date: Sat, 02 Jan 2027 03:25:02 +0000
Message-ID: <610413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610413
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see https://github.com/pypa/setuptools/tree/main/setuptools/_vendor

If I'm reading https://setuptools.pypa.io/en/latest/userguide/quickstart.html#basic-use correctly, it should be possible to devendor them by installing `setuptools[core]` and removing the `_vendor` directory.

cc @mweinelt

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610413
