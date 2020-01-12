From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/usbmuxd: Fix users.groups assignment
Date: Sun, 12 Jan 2020 15:55:14 +0000
Message-ID: <77566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77566
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change
A mistake was introduced in https://github.com/NixOS/nixpkgs/pull/63103

Ping @rnhmjoj 

###### Things done

- [x] Tested evaluation of a nixos configuration with usbmuxd enabled, now succeeds again

---
GitHub: https://github.com/NixOS/nixpkgs/pull/77566
base-commit: 48b537e12705edcc9573dfc39f4e550412342eb7
