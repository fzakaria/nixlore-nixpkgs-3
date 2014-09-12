From: "Davorak" <Davorak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stripHash documentation functionality mismatch
Date: Fri, 12 Sep 2014 04:23:43 +0000
Message-ID: <4045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4045
X-GitHub-Login: Davorak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[stripHash documentation](https://github.com/NixOS/nixpkgs/blob/15bb4c20e614ed6835c59c7c9101ee59eacbe473/doc/stdenv.xml#L1079) states that it prints out the stripped name to the `stdout`, but the [current function](https://github.com/NixOS/nixpkgs/blob/15bb4c20e614ed6835c59c7c9101ee59eacbe473/pkgs/stdenv/generic/setup.sh#L432) stores the value in `strippedName` instead.

The functionality in the documentation seems more convenient is there a reason not to switch to it?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4045
