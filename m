From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] apache-httpd: update minor versions of both 2.2 and 2.4 for security-related fixes
Date: Sat, 25 Jul 2015 15:02:04 +0000
Message-ID: <8985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8985
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latest available versions of both.

Should probably back-port these to stable too, but 2.4.12->2.4.16 might be a bit of a jump for stable. Possibly the right thing to do is to bring it up to just 2.4.14 on stable, which is the last release including security fixes.

?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8985
base-commit: 9d5508d85c33b8fb22d79dde6176792eac2c2696
