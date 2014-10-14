From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Remove "kde4_next"
Date: Tue, 14 Oct 2014 11:51:41 +0000
Message-ID: <4519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4519
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For more information see #4436

"kde4_next" makes no sense anymore because 4.14 is the last KDE 4 release. I think we should go further and remove this attribute name from nixpkgs. Note that `...x11/desktop-managers/kde4.nix` and `kde4_next.nix` differ from each other.

Maybe the best way would be to remove `kde4.nix` and rename `kde4_next.nix` to `kde4.nix`?

For future unstable/experimental KDE5 releases we can introduce `kde_latest` one something like that.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4519
