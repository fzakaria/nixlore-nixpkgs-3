From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wxPython-4.0 expression is not used
Date: Fri, 18 Jan 2019 01:17:12 +0000
Message-ID: <54235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54235
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is `pkgs/development/python-modules/wxPython/4.0.nix`, which however seems not to be used because `grep -r wxPython/4.0.nix pkgs/` yields no result. We should either make `pythonPackages.wxPython` point to it or remove the 4.0 expression.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54235
