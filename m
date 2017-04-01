From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: terminal-server: change display resolution?
Date: Sat, 01 Apr 2017 14:37:07 +0000
Message-ID: <24536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24536
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The NixOS terminal server ([Running your NixOS desktop in the cloud](http://nixer.ghost.io/nixos-in-the-cloud/)) seems to be working well but with a fixed display size of 1024x768. I would like to override this size but I am wondering how to do that?

The value is in the systemd environment for [FD_GEOM](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/terminal-server.nix#L38) but I am not sure how to override this in my NixOS config file i.e. without editing `terminal-server.nix` or defining a whole new service.

## Technical details

* System: 16.09.1836.067e66a (Flounder)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24536
