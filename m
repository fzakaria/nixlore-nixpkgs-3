From: "D01B0EB" <D01B0EB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firejail [Error: the sandbox is not setuid root]
Date: Fri, 03 Jun 2016 22:52:39 +0000
Message-ID: <15970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15970
X-GitHub-Login: D01B0EB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Can't run firejail. It throws "Error: the sandbox is not setuid root" all the time with any arguments. May be something misconfigured?
### Steps to reproduce

Install and run `firejail`
## Technical details
- System: 16.03.802.01f5711 (Emu)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.03.802.01f5711"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15970
