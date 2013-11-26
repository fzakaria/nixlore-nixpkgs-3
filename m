From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: We must renable nested configurations for grub
Date: Tue, 26 Nov 2013 02:02:24 +0000
Message-ID: <1278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1278
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Blacklisting some modules as alternative boot option is one reason:
https://github.com/NixOS/nixpkgs/issues/1224

Unfortunately this feature was dropped when the grub builder scripts were updated from .sh to .pl. Its' on my TODO list for a while, but I haven't had time yet.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1278
