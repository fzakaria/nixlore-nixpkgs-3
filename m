From: "MasseGuillaume" <MasseGuillaume@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kubectl autocompletion does not work with ohMyZsh
Date: Fri, 24 Jan 2020 16:42:45 +0000
Message-ID: <78424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78424
X-GitHub-Login: MasseGuillaume
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**To Reproduce**
```nix
programs.zsh = {
  enable = true;
  ohMyZsh.enable = true;
};

environment.systemPackages = [pkgs.kubectl];
```
**Expected behavior**

In a terminal, kubectl <tab> should autocomplete sub-commands

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78424
