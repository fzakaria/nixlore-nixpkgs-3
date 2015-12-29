From: "D01B0EB" <D01B0EB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mousepad texteditor with dbus-daemon use ~100 CPU.
Date: Tue, 29 Dec 2015 11:15:46 +0000
Message-ID: <12016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12016
X-GitHub-Login: D01B0EB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When run mousepad the CPU loads up to 100% (mousepad > 50, dbus-daemos > 40 % of CPU).
This reproduce permanently.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12016
