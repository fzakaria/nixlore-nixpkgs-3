From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Spurious syntax error in config.nix
Date: Tue, 23 Feb 2016 00:00:24 +0000
Message-ID: <13384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13384
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I execute nix-env it stops with the following error:
`error: syntax error, unexpected $end, at /home/username/.nixpkgs/config.nix:1:1`
and this is my ~/.nixpkgs/config.nix 

`{pkgs}: {allowUnfree=true;}`

the strange thing is the error disappear only if I delete config.nix,if I  comment those lines the error remain the same

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13384
