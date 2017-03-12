From: "alecmev" <alecmev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Sublime Text 3 failing to invoke gksu
Date: Sun, 12 Mar 2017 21:45:56 +0000
Message-ID: <23816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23816
X-GitHub-Login: alecmev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When opening a root-owned file, like `/etc/nixos/configuration.nix`, with user-launched Sublime, and trying to save it, I get the following error:
```
Failed to run cp '/tmp/<snip>.tmp' '<snip>' as user root.

Failed to communicate with gksu-run-helper.

Received:
 Unable to run /run/wrappers/bin/su: No such file or directory
While expecting:
 gksu: waiting
```
## Technical details

* System: 16.09.1827.f89ab94
* Nix version: 1.11.7
* Nixpkgs version: same as System, but I'm using **unstable** for sublime3

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23816
