From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feature Request - Wireless Regulatory Domain
Date: Mon, 01 May 2017 08:06:57 +0000
Message-ID: <25378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25378
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just an idea for a NixOS module setting for setting the wireless regulatory domain. Usually set by doing `iw reg set AU`.

Note that this isn't always possible depending on the wireless driver and wireless card, some cards like Intel have some sort of managed mode or hardware lock that auto locks it to somewhere. My intel 7265D actually fixes it to "00-World", seemingly not able to detect where it is or allow it to be manually specified.

I do not know how this interacts with hostapd country_code specification.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25378
