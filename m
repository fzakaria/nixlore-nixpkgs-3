From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Extract ocamlPackages into its own nix file
Date: Fri, 23 Sep 2016 18:36:47 +0000
Message-ID: <18890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18890
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Language environments should have their own files outside of `all-packages.nix`, so that users aren’t confused about the current scope (e.g. `callPackage` is overridden).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18890
