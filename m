From: "evrim" <evrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: grsec fix kernel version
Date: Fri, 12 May 2017 18:58:15 +0000
Message-ID: <25743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25743
X-GitHub-Login: evrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Hello, 

How can I fix the kernel version and continue with the grsec kernel?

# nixos-rebuild switch
building Nix...
building the system configuration...
error: Upstream has ceased free support for grsecurity/PaX.

See https://grsecurity.net/passing_the_baton.php
and https://grsecurity.net/passing_the_baton_faq.php
for more information.

(use ‘--show-trace’ to show detailed location information)


### Steps to reproduce



## Technical details
* System: 17.03.1057.c545296adc (Gorilla)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25743
