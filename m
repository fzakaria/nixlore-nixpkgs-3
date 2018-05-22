From: "zx2c4" <zx2c4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wireguard: bump version and limit platforms
Date: Tue, 22 May 2018 00:19:02 +0000
Message-ID: <40902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40902
X-GitHub-Login: zx2c4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not Linux or Windows software. The only platform this meant to be packaged for at the moment is Darwin. Do not package this for Linux. And obviously you didn't even test this on Windows since it doesn't build there.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40902
base-commit: 5da85431fb1df4fb3ac36730b2591ccc9bdf5c21
