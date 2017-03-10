From: "ldesgoui" <ldesgoui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: SteamCMD
Date: Fri, 10 Mar 2017 18:30:37 +0000
Message-ID: <23719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23719
X-GitHub-Login: ldesgoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT: steamcmd can be ran using steam-run

Hello,

I've tried making steamcmd work on NixOS (17.09pre102441.45344fd) but I was stopped by my lack of knowledge, I attempted patching the ELF binary following http://sandervanderburg.blogspot.fr/2015/10/deploying-prebuilt-binary-software-with.html, sadly it's throwing me 
`-bash: ./result/bin/steamcmd: Accessing a corrupted shared library`

Seems like steamcmd is not distributed by version either, would that refrain it from being a nixos package?

https://developer.valvesoftware.com/wiki/SteamCMD

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23719
