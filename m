From: "ashkitten" <ashkitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: arc-theme depends on gnome-shell
Date: Fri, 02 Aug 2019 08:41:55 +0000
Message-ID: <65779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65779
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

from [the readme of arc-theme](https://github.com/NicoHood/arc-theme/blob/master/README.md), it only optionally depends on gnome-shell and gtk for auto-detecting versions. if needed, we can supply the version strings without having to build the packages themselves.

seems a bit heavy-handed to build all of gnome-shell and its dependencies just to build a gtk theme when many users won't even be using gnome-shell.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65779
