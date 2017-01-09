From: "3noch" <3noch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Make fetchzip support urls like fetchurl does
Date: Mon, 09 Jan 2017 20:04:44 +0000
Message-ID: <21769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21769
X-GitHub-Login: 3noch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc pointed out that `fetchurl` supports a `urls` parameter for trying multiple URLs for the same resource. However, `fetchzip` is built in such a way that it doesn't support this feature. Hacking around it doesn't work either: https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchurl/default.nix#L83

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21769
