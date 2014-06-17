From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Linux: ath9k device loses connectivity
Date: Tue, 17 Jun 2014 06:53:01 +0000
Message-ID: <2993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2993
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Dell Latitude 6540 laptop with ath9k wireless
- running master with the default Linux kernel
- using NetworkManager
- will sometimes lose connectivity until I tell NetworkManager to stop and start wifi
- never happens on Ubuntu, so I'm guessing they have a patch

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2993
