From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-env -u replaced go with go-yaml
Date: Sun, 08 Feb 2015 21:21:21 +0000
Message-ID: <6243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6243
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran nix-env -u --always * and saw this:

upgrading ‘go-1.4.1’ to ‘go-1.4.1-yaml-v1-b0c168a’

Paging @lethalman because you made the yaml expression... I don't know whether this was a pre-existing problem though. I don't really use go.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6243
