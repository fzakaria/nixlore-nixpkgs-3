From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Sway 1.1 and swaybg
Date: Mon, 29 Apr 2019 19:18:42 +0000
Message-ID: <60434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60434
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to this thread https://github.com/swaywm/sway/issues/3861, sway 1.1 will be messaging soon. One of the changes has been that swaybg will now be a standalone project but they have specified that unlike the other standalone projects, sway will depend upon swaybg.
I have attempted to package swaybg on the nixpkgs-wayland overlay (https://github.com/colemickens/nixpkgs-wayland/pull/142) though we are wondering what the best way to package the dependency relation between the projects is. 
Would be good to see if anyone has any ideas.

@primeos @colemickens

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60434
