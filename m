From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sbt-with-scala-native sets a version that isn't used
Date: Mon, 02 Jul 2018 22:34:07 +0000
Message-ID: <42895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42895
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @MasseGuillaume,

If you `nix build nixpkgs.sbt-with-scala-native`, the result directory uses the name `sbt-1.1.6`. It appears to also be using the `1.1.6` tarball. In fact, I can't see that the version being set in `scala-native.nix` is having any impact at all on what's getting built.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42895
