From: "AveryLychee" <AveryLychee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemctl privilages lost on update to 17.03.1437.a2c7482319
Date: Sun, 09 Jul 2017 08:58:15 +0000
Message-ID: <27254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27254
X-GitHub-Login: AveryLychee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Before I updated to 17.03.1437.a2c7482319, I could run systemctl commands (such as `systemctl poweroff`) without any authentication required. Now, after the update, I must authenticate. No other configuration changes were made.

## Technical details

* System: (NixOS: 17.03.1437.a3c7482319)
* Nix version: 1.11.11
* Nixpkgs version: 17.03.1437.a3c7482319
* Sandboxing enabled: yes

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27254
