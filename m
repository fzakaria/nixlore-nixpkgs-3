From: "io41" <io41@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot update nixpkgs channel
Date: Sat, 26 Jul 2014 08:59:58 +0000
Message-ID: <3379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3379
X-GitHub-Login: io41
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a fresh install, i.e. `bash <(curl https://nixos.org/nix/install)`, and following the instructions on http://nixos.org/nixpkgs/download.html to get nixpkgs:
```
$ nix-channel --add https://nixos.org/channels/nixpkgs-unstable
$ nix-channel --update
```
the following error appears:
```
/Users/tim/.nix-profile/bin/nix-channel: unable to check `https://nixos.org/channels/nixpkgs-unstable'
```
The FAQ pages, nor any parts of the manual, nor google was able to yield any helpful hints as to the issue.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3379
