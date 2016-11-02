From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nodePackages: default to 4.x packages
Date: Wed, 02 Nov 2016 16:56:20 +0000
Message-ID: <20100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20100
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

In #19973 I changed `nodePackages` to export the v6.x node packages but these don't include `npm2nix` yet. I am not entirely sure why that is but the fact that it is missing does break things so lets set it back to v4 packages for now.

@svanderburg is there a specific reason that the v6 node packages don't include npm2nix ?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20100
base-commit: 7f805a60d89f8a92050cb035f4c85bb2a441a5aa
