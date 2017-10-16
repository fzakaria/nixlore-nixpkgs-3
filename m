From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Patches for WPA/WPA2 KRACK
Date: Mon, 16 Oct 2017 09:55:48 +0000
Message-ID: <30466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30466
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A tracking issue for patching KRACK — https://www.krackattacks.com/

Apparently, (almost?) all client WPA/WPA2 software needs patches.

`wpa_supplicant`:
> Linux's wpa_supplicant v2.6 is also vulnerable to the installation of an all-zero encryption key in the 4-way handshake.

Upstream repository https://w1.fi/cgit/hostap/log/ seems to contain the needed patches (publically committed a bit more than ten hours ago), hopefully the release is coming soon…

What other WPA/WPA2 client software do we have?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30466
