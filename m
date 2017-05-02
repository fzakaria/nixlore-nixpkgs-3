From: "bugworm" <bugworm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nvidia ftp server is discounted
Date: Tue, 02 May 2017 09:54:24 +0000
Message-ID: <25431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25431
X-GitHub-Login: bugworm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
As said here https://devtalk.nvidia.com/default/topic/1005867/unix-graphics-announcements-and-news/discontinuing-ftp-access-to-download-nvidia-com , you can't download nvidia drivers from ftp, and `services.xserver.videoDrivers = [ "nvidia" ]` downloads it from there.


### Steps to reproduce
Place `services.xserver.videoDrivers = [ "nvidia" ]` in your `configuration.nix`
`nixos-rebuild swith`


## Technical details

* System: NixOS `17.03.945.5acb454e2a (Gorilla)`
* Nix version: `nix-env (Nix) 1.11.8`
* Nixpkgs version: `17.03.945.5acb454e2a`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25431
