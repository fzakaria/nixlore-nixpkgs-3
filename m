From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] st: Update to 0.4.1 and add support for custom config
Date: Sun, 26 May 2013 12:20:28 +0000
Message-ID: <561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Simple terminal, doesn't have support for runtime configs(which is good, because it makes it super fast), but config is set in compile time, with header file. This commit adds support for setting custom config(for example to change theme).

I also updated it, because it now supports fontconfig, so you don't have to patch your fonts anymore like you do in uxrvt and similar ;)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/561
base-commit: d31b8b2988993d70aa88d02eed77d63430ab7de7
