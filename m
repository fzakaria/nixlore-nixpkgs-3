From: "goertzenator" <goertzenator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nano/nix highlighting barely legible under solarized light
Date: Tue, 16 Apr 2019 15:15:01 +0000
Message-ID: <59721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59721
X-GitHub-Login: goertzenator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Nix syntax highlighting in nano in a solarized light terminal has some barely legible colors (light gray)
Screenshot:
![image](https://user-images.githubusercontent.com/605072/56221128-46db0900-602f-11e9-9d36-ebcff5c36dc9.png)

There was no nix syntax highlighting prior to 19.03.


### Steps to reproduce
1. Install nixos 19.03.
2. Install Konsole.
3. Set color scheme to Solarized Light.


## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.34, NixOS, 19.03.172138.5c52b25283a (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.03.172138.5c52b25283a, unstable-19.03pre164964.b0f40b78513"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59721
