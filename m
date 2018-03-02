From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] initrd-ssh: Fix for new dropbear version.
Date: Fri, 02 Mar 2018 02:21:57 +0000
Message-ID: <36198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36198
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason 2018.76 dropped the -m flag.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36198
base-commit: 76a01ad9d15e798fcf8e55adaa659c389a4c3fdf
