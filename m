From: "wfranzini" <wfranzini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] minor improvement to nix installation instructions
Date: Mon, 14 May 2018 20:10:23 +0000
Message-ID: <40521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40521
X-GitHub-Login: wfranzini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in the command

	$ bash <(curl https://nixos.org/nix/install)

<(..) is a bashism.  The documentation now show a command that does
not require to be executed by bash.

###### Motivation for this change

Trying to install nix in an environment you have control over (think some cloud provider) fail if the
default shell is not bash.  This change make a minor improvement in the documentation.

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40521
base-commit: 318970454971380d62a12c07fbf60b6e36c34aae
