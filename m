From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Generalize dockerTools to other container platforms
Date: Mon, 07 Nov 2016 17:50:00 +0000
Message-ID: <20238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20238
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nice to do our part in reducing everyone's dependence on docker, in favor of tools like rkt and so on. I'm wondering if anyone would be opposed to renaming `dockerTools` to `containerTools` (possibly with an alias) and then iteratively adding support for e.g., rkt's ACI format. It seems like there's a lot of potential shared code between the different ecosystems, and the main thing that differs is the output format and a few smaller details.

cc @lethalman

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20238
