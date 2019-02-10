From: "AMDphreak" <AMDphreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Syntax errors in manual: {} without ; after
Date: Sun, 10 Feb 2019 08:29:58 +0000
Message-ID: <55506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55506
X-GitHub-Login: AMDphreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Throughout the manual there are lines that have {} blocks followed by ; to close each block, but there are also {} blocks with no ; to close each block. Isn't this a syntax error?

Example:

> ```
> { echelon = {
>     psk = "abcdefgh";
>   };
>   "free.wifi" = {};
> }
> ```

https://nixos.org/nixos/manual/options.html#opt-networking.wireless.networks

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55506
