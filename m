From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] networkmanager: load modules required for PPTP
Date: Fri, 24 Jan 2014 15:25:55 +0000
Message-ID: <1582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1582
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most PPTP VPN connections require the `ppp_mppe` module to be loaded. Without the module, the connection will fail producing no error message. It is much friendlier to users to load the module automatically when NetworkManager is enabled.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1582
base-commit: 13e13f279b61c35a744888196789187828c32295
