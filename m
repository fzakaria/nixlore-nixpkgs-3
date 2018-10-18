From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-option broken on lastest ustable
Date: Thu, 18 Oct 2018 09:07:34 +0000
Message-ID: <48655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48655
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
nixos-option programs.ipfs
This attribute set contains:
error:
syntax
error,
unexpected
:,
expecting

```


## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.74, NixOS, 19.03pre154487.0a7e258012b (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1pre6377_954d1f4d`
 - channels(root): `"nixpkgs-19.03pre154487.0a7e258012b"`
 - channels(pasquale): `"nixpkgs-19.03pre153701.46651b82b87"`
 - nixpkgs: `/home/pasquale/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48655
