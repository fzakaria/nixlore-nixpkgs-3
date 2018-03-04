From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add IP address calculation function
Date: Sun, 04 Mar 2018 17:03:55 +0000
Message-ID: <36299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36299
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Using nixos, it is useful to be able to make IP address calculations, for example:

1. Getting the network (e.g. `10.0.0.0`) from a cidr (`10.0.0.1/24`)
2. Getting the first/last/nth IP address from a cidr
3. Converting between prefixLength (`/24`) in netmask (`255.255.255.0`)

For example, this would enable defining `subnet` sections in dhcpd from a more compact format (`10.0.0.0/24` => `10.0.0.0 netmask 255.255.255.0`). Probably other packages configurations would benefit from those functions. 

I didn't find such functions in the manual.

Linked to https://github.com/NixOS/nix/issues/1532.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36299
