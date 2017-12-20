From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Horizontal lines displayed in Konsole
Date: Wed, 20 Dec 2017 11:32:23 +0000
Message-ID: <32889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32889
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When I press "arrow-down" in vim to go to the next line in rapid succession, I see horizontal lines as in the screenshot.

Emacs also has redraw issues where pressing "arrow down" in that it switches the buffer displayed.

### Steps to reproduce
Start konsole
`vim ./nixos/modules/services/editors/emacs.nix`
Press and hold <arrow down> .

## Workaround
Use gnome-terminal

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.13.4, NixOS, 17.09.git.39cd40f (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-17.09.2182.7f6f0c49f0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

![rendering_problem](https://user-images.githubusercontent.com/34454443/34205155-a2aac3da-e581-11e7-8e85-0d299253ab55.png)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32889
