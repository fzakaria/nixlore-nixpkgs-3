From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdenlive is marked broken
Date: Thu, 02 Mar 2017 17:41:54 +0000
Message-ID: <23399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23399
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
It uses ``phonon-backend-vlc``, which uses ``vlc``, which is [marked broken](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/video/vlc/default.nix#L79) when used with ``qt 5.7.0``.
I've tried building with another qt but have failed so far.

If someone gives me a pointer I'll fix it for [17.03](https://github.com/NixOS/nixpkgs/issues/23253).

## Technical details

* System: 17.03.git.930fe75
* Nix version: nix-env (Nix) 1.11.7
* Nixpkgs version: warning: Nix search path entry ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs’ does not exist, ignoring
"17.03pre102030.8b40d2e"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23399
