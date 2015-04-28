From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gnome3.16: new dconf-editor package
Date: Tue, 28 Apr 2015 00:59:10 +0000
Message-ID: <7594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7594
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`dconf-editor` used to ship with the `dconf` package, but not any more. This PR pulls the definition of the package sets from the gnome3 module into the package itself, so that definitions of package sets may vary for different gnome versions. Then it adds the new `dconf-editor` package.

This is based on the recent gnome316 work by @lethalman , which got merged to staging and seems not to be in master yet, so I based the PR on current staging.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7594
base-commit: 6a366d535a6cbb6f524063da3b3134b6cf3d7093
