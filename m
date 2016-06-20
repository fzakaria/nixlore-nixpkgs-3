From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Allow 'double dash' syntax for nix-shell command
Date: Mon, 20 Jun 2016 16:27:19 +0000
Message-ID: <16364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16364
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nice to be able to do something like this: 

`nix-shell -p my-package -- exe using -my --package` which is equivalent to `nix-shell -p my-package --command 'exe using -my --package'`

There plenty of precedence for this in other packages, and even elsewhere in the nix ecosystem: `nixops ssh machineName -- some command -with --flags`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16364
