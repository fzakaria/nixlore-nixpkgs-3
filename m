From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS cross-compile support
Date: Wed, 12 Nov 2014 17:11:44 +0000
Message-ID: <4963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4963
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is good support for cross-compilation in nixpkgs, but as far as I can tell, none in NixOS. This has a drastic impact on the usefulness of cross-compiling within Nix.

Ideally one would be able to:
- Build a cross-compiled system configuration.
- Deploy the system to a local storage medium (like nixos-install).
- Deploy the system via nixops (basic ssh deployment).
- Build a target-specific firmware image (where applicable).

I am prepared to work on this, but I would first like some guidence from people familiar with the NixOS code.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4963
