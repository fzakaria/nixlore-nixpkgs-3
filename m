From: "akamaus" <akamaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 3Q UN50 wireless adapter doesn't work
Date: Sun, 21 May 2017 12:29:19 +0000
Message-ID: <25963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25963
X-GitHub-Login: akamaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos-17.03 installer can't connect to wireless network.
wpa_supplicant can't find the network.  

Device is based on rtl8192cu chipset. Driver included in kernel is known to be buggy. Apparently here is a fixed version: https://github.com/pvaret/rtl8192cu-fixes

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25963
