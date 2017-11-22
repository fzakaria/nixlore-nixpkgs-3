From: "Rovanion" <Rovanion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] user-mgmt.xml: extraUsers => users
Date: Wed, 22 Nov 2017 16:54:31 +0000
Message-ID: <31941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31941
X-GitHub-Login: Rovanion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

According to #nixos@freenode these are the proper names for these configuration settings.

###### Things done

Changed extraUsers => users and extraGroups => groups in nixos manual chapter 7.

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31941
base-commit: 6b21d3acd7b74b399d3e828768c53d90b04ef893
