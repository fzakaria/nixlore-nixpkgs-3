From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opening libreoffice writer's open dialog causes an immediate quit of the application
Date: Mon, 15 Jul 2013 21:22:24 +0000
Message-ID: <759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/759
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(still investigating details)
1. Installed libreoffice from the binary cache using "nix-env -i libreoffice". 
2. executed "swriter"
3. opened the "open document" dialog

What I'd expect is for the open dialog to appear. Instead swriter immediately exits.

todo:
- fault or normal exit?
- backtrace if fault?
- are my local nixos/nixpkgs modifications responsible?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/759
