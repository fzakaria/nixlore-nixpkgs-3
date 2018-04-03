From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: home-assistant: add support for selecting the package / introduce latest variant
Date: Tue, 03 Apr 2018 03:39:29 +0000
Message-ID: <38363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38363
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```home-assistant``` runs with a very aggressive release schedule - every 2 weeks which will make things "interesting" for stable.

I suggest we add a ```home-assistantLatest``` derivation that tracks the latest upstream and then makes the package configurable in the nixos module similarly to how it's done with nginx.

Cc: @dotlambda

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38363
