From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VirtualBox ova should have a swap file by default
Date: Sat, 09 Mar 2019 21:50:38 +0000
Message-ID: <57171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57171
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The VirtualBox ova file runs out of memory pretty quickly. As a backup we should have a swap file to store excess memory, especially for memory hungry programs like Nix.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57171
