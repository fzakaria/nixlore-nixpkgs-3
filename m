From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re-enable some SysRq-s disabled by pulling in systemd defaults
Date: Sun, 29 Mar 2020 15:31:57 +0000
Message-ID: <83694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83694
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/66482 disables too many SysReq
via https://github.com/systemd/systemd/blob/69d06b7acfd582d8f0b6978b29ba96a32aca47ff/sysctl.d/50-default.conf#L19
The obvious problems ensue.

We've been told debian uses 438.

cc @flokli

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83694
