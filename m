From: "kampfschlaefer" <kampfschlaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] [RFC] hostbridge and IPv6 for containers
Date: Sun, 31 Jan 2016 21:26:36 +0000
Message-ID: <12736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12736
X-GitHub-Login: kampfschlaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi all,

scratching my own itch I had some ideas on how to a) give nixos containers IPv6 and b) allow declarative containers to join an existing bridge for connectivity.

What I mostly do not like yet: It should be possible to define the network-settings inside the container with `networking.interfaces.eth0.*` instead of defining it from the outside.

So please comment on this, maybe I can rework this into something usable to get IPv6 and bridging to declarative containers.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12736
base-commit: 1def2d06c800d518095f19fabba25be3dc0ac57c
