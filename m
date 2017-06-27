From: "michalpalka" <michalpalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xen: use system ipxe instead of internal one
Date: Tue, 27 Jun 2017 12:25:47 +0000
Message-ID: <26899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26899
X-GitHub-Login: michalpalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Currently, the xen pulls its own instance of ipxe: [pkgs/applications/virtualization/xen/4.5.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/virtualization/xen/4.5.nix#L134).

It would be good to use the system ipxe, and/or to make it optional, as mentioned in #26492.


## Technical details

* System: `17.09.git.c38a36f (Hummingbird)`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26899
