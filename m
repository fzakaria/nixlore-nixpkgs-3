From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Host OpenJDK bootstrap somewhere more official than a random dropbox
Date: Fri, 04 Mar 2016 03:39:46 +0000
Message-ID: <13663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13663
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe your issue here

If you check https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/openjdk/bootstrap.nix#L11, you'll see that it's hosted on a dropbox, presumably @wkennington's. It would be nice if we could host those on tarballs.nixos.org and have a trusted process build them.
### Expected result

A tarballs.nixos.org URL
### Actual result

A dropbox.com URL
### Steps to reproduce

Read the .nix file.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13663
