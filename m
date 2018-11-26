From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package update required: Teamviewer 13 -> Teamviewer 14
Date: Mon, 26 Nov 2018 09:32:01 +0000
Message-ID: <51059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51059
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Teamviewer has *no* backwards compatibility between releases, which means that if I upgrade Teamviewer on one operating system (because of other incompatibilities, not because I want to) I also require an upgrade on NixOS. 

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.82, NixOS, 18.09.git.51076ed (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51059
