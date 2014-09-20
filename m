From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Maven builder doesn't depend on maven
Date: Sat, 20 Sep 2014 05:34:50 +0000
Message-ID: <4179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4179
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing seems to use it from what I can see, but it seems to be impure and rely on an existing maven installation. 

The path I'm talking about is `pkgs/build-support/release/maven-build.nix`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4179
