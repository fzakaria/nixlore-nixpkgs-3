From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Doc: How to check that "all depending packages build"
Date: Fri, 01 Nov 2019 03:35:20 +0000
Message-ID: <72403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72403
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The documentation states that i should check that "all depending packages build". But how?

https://nixos.org/nixpkgs/manual/#chap-reviewing-contributions

The "Building the package locally." point has two options: doing it manually and rebasing onto nixos-unstable or using nix-review.

The manual part leaves you with a nixpkgs checkout. Please explain how to build a package (nix build ...) AND how to build all depending packages.

Does nix-review build all depending packages? If so, please add that information there! Of not, explain how to do it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72403
