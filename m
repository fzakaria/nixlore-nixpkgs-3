From: "KaiSforza" <KaiSforza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vim: Add python3 support to vim_configurable
Date: Tue, 17 Mar 2015 21:34:10 +0000
Message-ID: <6865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6865
X-GitHub-Login: KaiSforza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WARNING: I have no idea what I'm doing, but this seems to work and lets me build a package that has python 3 enabled and python disabled just fine. By default it builds the same way it normally does. It may need some conditionals to disable python when python3 is enabled, because if I'm not mistaken, python will take precedence over python3, which is probably not what people want when building with python3 enabled.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6865
base-commit: 22625fbf37bd463b32a8b87bec8bbaa9250a5124
