From: "burke" <burke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix notmuch for darwin
Date: Wed, 02 Dec 2015 19:00:48 +0000
Message-ID: <11410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11410
X-GitHub-Login: burke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- The existing `preFixup` hack for darwin doesn't appear to be necessary anymore
- I had to fix the paths for `libtalloc`
- I relaxed the `platforms` restriction to `unix`. It certainly works on darwin with this change, and could likely work on *bsd, though I haven't tested. (or should I just make it gnu+darwin?)

(This is my first time working with nix, please let me know if I've done everything horribly incorrectly :smile:)

@chaoflow @garbas

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11410
base-commit: a4a334bbe0d4f3ff2830229354689397ab57dcd5
