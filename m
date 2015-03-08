From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xorg-server: add Xephyr
Date: Sun, 08 Mar 2015 15:51:52 +0000
Message-ID: <6715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6715
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's needed e.g. for sddm "preview" feature to work. I don't know if it's the right place to add this flag (and maybe it shouldn't be enabled on Darwin?).

cc @vcunat @cstrahan (via `git blame`, sorry if I bothered a wrong person)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6715
base-commit: 3d0a6819dace56df1ad0a48c372ffc25d335e68d
