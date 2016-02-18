From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix sha256 for alsa-tools.
Date: Thu, 18 Feb 2016 11:44:22 +0000
Message-ID: <13095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13095
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In 6e56e09c379122ecbb871e38588416ed88e67b56, the sha256 for alsa-tools is clearly the same as that for alsa-utils.  Presumably just a copy-pasta accident on the part of @heydojo.

I used nix-prefetch-url to get the appropriate value.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13095
base-commit: b3f764428f87ad2b4b3fb32de350a404272ce40e
