From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: idea-ultimate: idea fails to start when hidpi mode is enabled
Date: Fri, 08 Jan 2016 07:51:50 +0000
Message-ID: <12228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12228
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS unstable has now Intellij Idea 15.0.1 and 15.0.2 is already in master. Idea >= 15 is supposed to support hidpi resolutions, but I cannot get it to work. It didn't auto-detect itself and copying and editing .vmoptions-files from /nix/store into ~/.IntellijIdea-folder didn't have effect. Any other NixOS users with hidpi screens around? Any tips would be appreciated (I'm new to hidpi on Linux).

Gnome 3 did auto-configure itself properly to run in its hidpi-mode (scaling-factor 2).

http://blog.jetbrains.com/idea/2015/07/intellij-idea-15-eap-comes-with-true-hidpi-support-for-windows-and-linux/

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12228
