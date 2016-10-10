From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation for Agda packages?
Date: Mon, 10 Oct 2016 19:53:24 +0000
Message-ID: <19434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19434
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been trying for two days, without success, to load and use agda-stdlib.
The [agda documentation](http://agda.readthedocs.io/en/latest/tools/package-system.html) says a `standard-library.agda-lib` should be found in the directory but it's not the case for agda-stdlib. The file is in the project root but it seems only `/src` is in the nix store.

Also do you really have to manually specify libraries in a file to use them? Can't this be automated?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19434
