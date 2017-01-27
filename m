From: "tg-x" <tg-x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: allow multiple SOCKS service instances
Date: Fri, 27 Jan 2017 23:10:16 +0000
Message-ID: <22216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22216
X-GitHub-Login: tg-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently it is only possible to configure a single dante and nylon instance:

- https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/dante.nix
- https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/nylon.nix

It would useful to allow multiple instances, just like in case of e.g. openvpn:

- `services.dante.<name>...`
- `services.nylon.<name>...`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22216
