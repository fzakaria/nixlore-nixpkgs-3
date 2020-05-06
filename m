From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: BOINC Module: Make RPC password configurable
Date: Wed, 06 May 2020 17:36:20 +0000
Message-ID: <87120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87120
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be useful to be able to configure the "GUI RPC password" using NixOS. This way you could use the same password on all your hosts and connect easier with the GUI Manager.

The password is saved in `${cfg.dataDir}/gui_rpc_auth.cfg`.

>When BOINC client first runs, it generates a random password. You can change it if you like; max length is 255 characters.

https://boinc.berkeley.edu/wiki/Controlling_BOINC_remotely#Remote_access

cc maintainer @kierdavis

---
GitHub: https://github.com/NixOS/nixpkgs/issues/87120
