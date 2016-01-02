From: "bmorphism" <bmorphism@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] thinkfan levels option to control actuation points
Date: Sat, 02 Jan 2016 09:54:49 +0000
Message-ID: <12086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12086
X-GitHub-Login: bmorphism
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default actuation points in thinkfan.conf for fan levels are a little too aggressive, resulting in the fan speed adjustment that is too noticeable.

Added levels option to services.thinkfan in order to manually control this part of the config through configuration.nix.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12086
base-commit: 4f08cb0de95e34409845ebe3564aca796bc6ea66
