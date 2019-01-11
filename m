From: "eldracode" <eldracode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to start display-server at the start of installation
Date: Fri, 11 Jan 2019 15:22:20 +0000
Message-ID: <53804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53804
X-GitHub-Login: eldracode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When I tried to start the display server at the time of installation, Screen goes blank for 3 times and then back to the tty .


### Steps to reproduce
1. Boot using LiveUSB of NixOS
2. type "systemctl start display-server"

## Technical details
Here's the configuration of my laptop : 
MSI GF63-8RC
intel i5 8300H
NVidia Geforce GTX 1050
8GB RAM

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

I am also attaching the output of "systemctl status display-server"
https://imgur.com/a/t0AX5IG

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53804
