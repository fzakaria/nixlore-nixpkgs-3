From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot build system with `boot.plymouth.enable = true`
Date: Thu, 04 Aug 2016 17:04:41 +0000
Message-ID: <17513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17513
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Enabling plymouth causes a build failure in the stage-1 boot utils. No error message is produced from the builder. The `extra-utils` builder fails while copying libraries.
## Technical details
- System: fbea275286fd55db5655012d6a5fe68c297508ff
- Nix version: 1.12pre4523_3b81b26

CC: @abbradar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17513
