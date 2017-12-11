From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SoftEther VPN is broken
Date: Mon, 11 Dec 2017 22:35:14 +0000
Message-ID: <32581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32581
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
$ nix-shell -p softether --run vpnclient
/home/chronos/.nix-profile/bin/vpnclient: line 2: /var/lib/softether/vpnclient/vpnclient: No such file or directory
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.4, NixOS, 18.03.git.cdde22a (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"overlay, nixos-18.03pre121925.3eccd0b11d1"`
 - channels(chronos): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32581
