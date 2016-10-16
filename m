From: "ss1h2a3tw" <ss1h2a3tw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: remmina failed to add new remote entry
Date: Sun, 16 Oct 2016 15:13:23 +0000
Message-ID: <19600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19600
X-GitHub-Login: ss1h2a3tw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

when adding new entry , changing protocol will cause SIGTRAP with
`GLib-GIO-ERROR **: No GSettings schemas are installed on the system`

seems to be something like https://github.com/NixOS/nixpkgs/issues/2295
### Steps to reproduce

installing remmina
version: remmina-1.2.0-rcgit.15
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)

16.09.773.b8ede35 (Flounder)
- Nix version: (run `nix-env --version`)

nix-env (Nix) 1.11.4
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

"16.09.773.b8ede35"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19600
