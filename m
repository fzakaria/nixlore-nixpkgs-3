From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Patch upstream to correctly handle install_data/data_files in Python
Date: Wed, 12 Nov 2014 20:59:42 +0000
Message-ID: <4968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4968
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://bitbucket.org/pypa/setuptools/issue/130/install_data-doesnt-respect-prefix

This is currently needed for some packages like `xpra`.
- [ ] update Python docs
- [ ] fix packages using the current workaround
- [ ] open PR upstream

Current workaround for `xpra`: https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/X11/xpra/default.nix#L45

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4968
