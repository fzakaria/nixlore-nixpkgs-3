From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Clean up GitHub releases and tags
Date: Tue, 02 Jul 2019 00:03:15 +0000
Message-ID: <64077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64077
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We link to GitHub releases on https://nixos.org/nixpkgs/download.html now. (last section)

So i would like to have a clean list of just official releases. (to improve user experience and be more professional)

So i suggest to remove tags and GitHub releases like these:

- backups/* (https://github.com/NixOS/nixpkgs/releases/tag/backups%2Fstdenv-updates%4034093)
- program@version https://github.com/NixOS/nixpkgs/releases/tag/black%402016-05-13
- *-beta (?) (https://github.com/NixOS/nixpkgs/releases/tag/15.09-beta)
- https://github.com/NixOS/nixpkgs/releases/tag/last-glibc-2.13

The question is, are these still useful for anyone or where they just temporary tags?

@kamilchm @domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64077
