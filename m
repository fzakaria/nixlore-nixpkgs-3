From: "armijnhemel" <armijnhemel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wrong license tag for pyaxmlparser
Date: Sat, 19 Jan 2019 21:03:00 +0000
Message-ID: <54338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54338
X-GitHub-Login: armijnhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/0f3758b5e6424292a79c16db6ecb71add42f4139/pkgs/development/python-modules/pyaxmlparser/default.nix#L31

This license is incorrect. The license in the upstream project is not correct, as there are files copied from Androguard that have the Apache 2 license:

https://github.com/appknox/pyaxmlparser/blob/master/pyaxmlparser/axmlparser.py

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54338
