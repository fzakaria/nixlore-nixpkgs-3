From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CODEOWNERS: exclude lib/maintainers.nix from the match?
Date: Wed, 08 Nov 2017 17:15:12 +0000
Message-ID: <31401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31401
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra and @nbp are listed as code owners for `/lib`. That means they are requested for review whenever a new maintainer is added to the list. Last matching pattern is used, so if `/lib/maintainers.nix` is added on its own line without any users, this would be fixed.

Feel free to close if this is intended.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31401
