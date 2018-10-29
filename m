From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gitea can't intialize repositories during creation
Date: Mon, 29 Oct 2018 15:44:46 +0000
Message-ID: <49404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49404
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Enabling the `Initialize Repository` option during repository creation makes it fail with Internal Server Error.

Additionally, the repository creation page doesn't list `.gitignore`, `License` and `README` templates.

### Steps to reproduce

Enable `services.gitea` in NixOS configuration, open Gitea in browser, register a user, go to Create Repository page, enter repository name, check the `Initialize Repository` checkbox, click `Create  Repository`, see it fails.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.76, NixOS, 18.09.932.09195057114 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(paul): `""`
 - channels(root): `"nixos-18.09.932.09195057114, nixos-unstable-19.03pre155751.45a419ab5a2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49404
