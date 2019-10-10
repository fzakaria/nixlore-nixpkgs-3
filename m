From: "rbrewer123" <rbrewer123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vixie crontab(5) man page does not mention @reboot
Date: Thu, 10 Oct 2019 11:37:40 +0000
Message-ID: <70906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70906
X-GitHub-Login: rbrewer123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The man page for vixie cron's crontab format in nixos 19.03 does not mention the `@reboot` frequency directive, even though cron supports it.

**To Reproduce**
Steps to reproduce the behavior:
1. man 5 crontab
2. Search for reboot
3. Nothing found

**Expected behavior**
The man page should document `@reboot` and any other `@` frequency directives that are supported by the underlying cron.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
- cron
```

cc @aanderse

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70906
