From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Secrets handling in mailman server
Date: Tue, 07 Jan 2020 20:44:20 +0000
Message-ID: <77274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77274
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Hard-coded secret key

**To Reproduce**

1. `nixpkgs$ head -n 43 pkgs/servers/mail/mailman/settings.py | tail -n 1`

**Expected behavior**

secure secrets handling

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77274
