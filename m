From: "bqv" <bqv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3.7-aiohttp-3.6.2 fails installtests on arm
Date: Sun, 19 Jan 2020 08:54:26 +0000
Message-ID: <78016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78016
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Upstream bug**

https://github.com/aio-libs/aiohttp/issues/4515

**Metadata**
 - system: `"armv7l-linux"`
 - host os: `Linux 4.19.75, NixOS, 20.03pre204199.3140fa89c51 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(root): `"nixos-20.03pre209226.d7627dd2df9"`
 - channels(leaf): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information: @dotlambda
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: pkgs.pythonPackages.aiohttp
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78016
