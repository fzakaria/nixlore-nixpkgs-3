From: "felix-eku" <felix-eku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to set 'allowUnfree = true;'
Date: Tue, 17 Jun 2014 18:46:37 +0000
Message-ID: <2998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2998
X-GitHub-Login: felix-eku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to install skype with:

```
 nix-env -iA nixos.pkgs.skype --arg config '{ allowUnfree = true; }'
```

But I still get the same error as without `--arg config '{ allowUnfree = true; }'`, which is telling me that I should add `--arg config '{ allowUnfree = true; }'` to the command line.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2998
