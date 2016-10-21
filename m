From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Running the brackets editor in a terminal fails
Date: Fri, 21 Oct 2016 21:53:26 +0000
Message-ID: <19760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19760
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Launching `brackets` after installation yields the following error:

```
→ brackets
/home/nix/.nix-profile/bin/brackets: /nix/store/xrkgb8r0qpm6c5n25ddansxqyv0pw3iw-brackets-1.5/opt/brackets/.brackets-wrapped: /bin/bash: bad interpreter: No such file or directory
/home/nix/.nix-profile/bin/brackets: line 3: /nix/store/xrkgb8r0qpm6c5n25ddansxqyv0pw3iw-brackets-1.5/opt/brackets/.brackets-wrapped: Success
```
### Steps to reproduce

In a terminal:
1. → nix-env -iA nixos.brackets
2. → brackets
## Technical details
- System: 

```
→ nixos-version 
16.09.773.b8ede35 (Flounder)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19760
