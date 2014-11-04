From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] thunderbird-bin: update script to uses sha1 from mozilla
Date: Tue, 04 Nov 2014 13:35:50 +0000
Message-ID: <4829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4829
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this patch, auto-generated hashes are stored in a separate file. We can safely edit default.nix.
Now we use sha1 hashes provided by Mozilla, so that downloading sources is no longer required to update the Nix expression.

Reopening #4540 with rebased branch and more appropriate commit message.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4829
base-commit: 60ad5c2b4e88b446e54d44a176365429696378c2
