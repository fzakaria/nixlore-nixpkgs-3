From: "simendsjo" <simendsjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-env broken
Date: Fri, 22 Feb 2019 18:53:34 +0000
Message-ID: <56215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56215
X-GitHub-Login: simendsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

nix-env doesn't work

### Steps to reproduce

```
$ nix-env -q
error: syntax error, unexpected $end, at /nix/store/8ygqmjw2dgrqi62pkgdkhdp9xawz33ya-env-manifest.nix:1:1
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.101, NixOS, 18.09.2203.9bd45dddf81 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.2247.3276e04a39e"`
 - channels(simendsjo): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56215
