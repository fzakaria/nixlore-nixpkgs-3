From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild / install-grub.pl broken in current master (may break upgrading between major NixOS releases)
Date: Tue, 23 Sep 2014 16:57:15 +0000
Message-ID: <4236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4236
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can no longer update my system:

```
# nixos-rebuild boot 
building the system configuration...
updating GRUB 2 menu...
fileparse(): need a valid pathname at /nix/store/pmashz5671fadjfyxaxf6r0bcz5839m4-install-grub.pl line 361.
warning: error(s) occured while switching to the new configuration
```

This happens in revision b26da01082f537b06af82b6262d877dd5171955a (and before).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4236
