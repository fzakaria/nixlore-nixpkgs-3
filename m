From: "freeman42x" <freeman42x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: System sound and pop-up notifications broken on 20.03 Beta
Date: Sun, 19 Apr 2020 12:58:14 +0000
Message-ID: <85559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85559
X-GitHub-Login: freeman42x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

After upgrade of NixOS from 19.03 to 20.03 Beta sound and pop-up system notifications stopped working for some programs such as Pidgin or Hexchat.

The system notifications are still working fine for Slack, Riot or Discord for example.

**To Reproduce**

Upgrade NixOS to 20.03 Beta

**Expected behavior**

Expecting system notifications to work.

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.32, NixOS, 20.03beta1405.a17e021b948 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.03beta1405.a17e021b948"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85559
