From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [WIP]libsoup: 2.54.1 -> 2.55.90 & vala_0_23 -> vala_0_32
Date: Mon, 22 Aug 2016 00:21:21 +0000
Message-ID: <17904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17904
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

maintenance ( https://github.com/GNOME/libsoup/commits/master nothing changed in the APIs)
vala_0_23 -> vala_0_32
miscellaneous cleanup

Note: Builds fine. But I couldn't test it. I tried building both midori and surf against the commit but they kept trying to rebuild webkitgtk...

I'm not seeing any reason to rush an update without testing but I'll leave it to the reviewer to decide whether to merge or wait until unstable updates.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17904
base-commit: ba50fd71700bf796ea2339115733ca5a850015ea
