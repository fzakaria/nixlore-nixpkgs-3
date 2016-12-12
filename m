From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Builder helm from source
Date: Mon, 12 Dec 2016 23:32:51 +0000
Message-ID: <21106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21106
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Currently helm is downloaded as static binary, but could be built from source. While this is not a party breaker, we tend to have packages built from source. If someone will have time and will to learn how to package go packages, it's a good example to package. In general using `buildGoPackage` could do the trick, but not always. `go2nix` could also be usefull sometimes.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21106
