From: "ChrisJefferson" <ChrisJefferson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't access shared folder in virtualbox appliance
Date: Fri, 27 May 2016 16:27:32 +0000
Message-ID: <15760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15760
X-GitHub-Login: ChrisJefferson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In the virtualbox appliance on the nixos main page, I can't access shared folders, as they live in the `/media` directory, which is not accessible by the 'demo' user (I can change to root, but that a bit painful)
### Steps to reproduce

Download virtualbox appliance, install into virtualbox
Add a shared folder
Try to go into the `/media` directory
## Technical details
- System: 16.03.858.b8d7324 (Emu)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.03.858.b8d7324

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15760
