From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] start dhcpcd after network-interfaces
Date: Sun, 31 Aug 2014 12:36:14 +0000
Message-ID: <3899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3899
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this might fix a race condition with dhcpcd and my Wifi, causing me not to have Internets every once in a while on boot. When that happens, a systemctl restart dhcpcd always fixes it.

@the-kenny was also affected I believe.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3899
base-commit: 538195e088be108e741d2f3b5df24470c5704762
