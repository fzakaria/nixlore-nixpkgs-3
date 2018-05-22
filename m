From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wireguard-tools: clean up, wrap w/ wireguard-go on Darwin
Date: Tue, 22 May 2018 01:21:07 +0000
Message-ID: <40907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40907
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirelagin @zx2c4 

Cleans up derivation (consolidates some things), also note that systemd unit is now built unconditionally (it is just a text file anyway). On Darwin, `wg` and `wg-quick` are wrapped together with `wireguard-go`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40907
base-commit: ed8267495423052600abc1bb4865be7fc9921f48
