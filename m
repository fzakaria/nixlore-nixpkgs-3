From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: keepass: no way to install plugins
Date: Tue, 17 May 2016 09:13:26 +0000
Message-ID: <15514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15514
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm trying to install a plugin to keepass. [The keepass plugin-documentation](http://keepass.info/help/v2/plugins.html) says to place it in a folder named _plugins_ next to the executable, which is in the nix store and therefore not writable.
## Technical details
- System: 6.09pre83100.25e3c09 (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09pre83100.25e3c09

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15514
