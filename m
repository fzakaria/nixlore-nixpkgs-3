From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Copy over libGLESv2 and libEGL too for nVidia blob
Date: Fri, 08 Aug 2014 23:16:41 +0000
Message-ID: <3498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3498
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This copies over libEGL.so and libGLESv2.so which were the source of my trouble over at http://lists.science.uu.nl/pipermail/nix-dev/2014-August/013825.html . 

I think we should simply copy every `.so` file there is in the directory rather than be selective for no reason. I did not do so in this PR because of the way it was done already but I see no downside.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3498
base-commit: 83cf279452f839ba3be3c40b0fd87246100c0e00
