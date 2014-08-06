From: "wereHamster" <wereHamster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fix 'Getting Nixpkgs' documentation
Date: Wed, 06 Aug 2014 17:57:25 +0000
Message-ID: <3480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3480
X-GitHub-Login: wereHamster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

http://nixos.org/nixpkgs/download.html

The command `nix-channel --add https://nixos.org/channels/nixpkgs-unstable` does not work for me. I have to use the plain HTTP url, otherwise `nix-channel --update` fails with:

```
host# nix-channel --update
/root/.nix-profile/bin/nix-channel: unable to check `https://nixos.org/channels/nixpkgs-unstable'
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3480
