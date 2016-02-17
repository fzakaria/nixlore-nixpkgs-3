From: "tg-x" <tg-x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rmilter: remove invalid debug option
Date: Wed, 17 Feb 2016 22:39:15 +0000
Message-ID: <13080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13080
X-GitHub-Login: tg-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no debug option available, setting it causes the daemon fail to start.
```
# rmilter -d
rmilter: invalid option -- 'd'
Rapid Milter Version 1.6.7
Usage: rmilter [-h] [-d] -c <config_file>
-n - do not daemonize on startup
-h - this help message
-c - path to config file
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13080
base-commit: 81fe3eb13f3457d1db41ef5ff6adfb0e7ff648af
