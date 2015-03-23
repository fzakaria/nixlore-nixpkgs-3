From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libc++abi broken on Darwin
Date: Mon, 23 Mar 2015 14:45:47 +0000
Message-ID: <6949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6949
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See http://hydra.nixos.org/build/20597887. Since this is a dependency of stdenv, nothing builds anymore.

May be a cmake issue.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6949
