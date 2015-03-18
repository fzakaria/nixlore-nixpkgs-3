From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/cadvisor: fixes
Date: Wed, 18 Mar 2015 13:33:02 +0000
Message-ID: <6875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6875
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- run as non root user, because of docker
- run docker by default

So basically just run it is as root, until docker fixes permissions, i left user id in ids.nix, because i'm sure docker will fix it some day.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6875
base-commit: 506cbf05a9460ae452c29ebd1324eeae04082a2e
