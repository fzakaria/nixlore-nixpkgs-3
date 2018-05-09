From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ps: UNKNOWN version reported by ps
Date: Wed, 09 May 2018 13:18:11 +0000
Message-ID: <40224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40224
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```nix-shell -I nixpkgs=channel:nixos-unstable -p procps --run 'ps --version'```
returns
`ps from procps-ng UNKNOWN`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40224
