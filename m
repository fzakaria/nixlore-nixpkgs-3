From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SteamPlay Compatibility Tools: Proton-GE, Boxtron, Roberta, Luxtorpeda
Date: Wed, 13 Nov 2019 05:01:03 +0000
Message-ID: <73323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73323
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
As many of you already know, Steam has a built in compatibility tool for playing Windows games on Linux called Proton. In addition there's several other compatibility tools that have been made by the community.

Recently Steam has officially added the ability for distributions to package their own compatibility tools: https://github.com/ValveSoftware/steam-for-linux/issues/6310

I propose packaging the following known projects:
* Proton-GE: https://github.com/GloriousEggroll/proton-ge-custom
* Boxtron: https://github.com/dreamer/boxtron
* Roberta: https://github.com/dreamer/roberta
* Luxtorpeda: https://github.com/dreamer/luxtorpeda

Some of the projects listed above have NixOS specific issues, for example: https://github.com/dreamer/roberta/issues/6

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73323
