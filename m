From: "devhell" <devhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mp3val: Better installPhase
Date: Mon, 26 Oct 2015 17:40:42 +0000
Message-ID: <10628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10628
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned by @aszlig, it's more elegant and sane to use coreutils'
`install`. This commit also changes `platforms` to `unix` since this
should also compile on Darwin for example.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10628
base-commit: 6e9f77dc29b76ac80de3b3a06c7347dc9f8c657f
