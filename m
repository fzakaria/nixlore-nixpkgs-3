From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: TOR service directory permissions
Date: Fri, 07 Sep 2018 03:07:35 +0000
Message-ID: <46271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46271
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Certain services and programs require read access to the TOR base/data directory, and specifically in my case, the control authorization cookie (control_auth_cookie).

I'd like to request TOR base/data directory permissions be either automatically readable to the TOR group, including files in the top-level directory, or an extra option in the service to enable the aforementioned.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.6, NixOS, 19.03pre151837.ca2ba44cab4 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1`
 - channels(root): `"nixos-19.03pre151837.ca2ba44cab4, nixpkgs-18.09pre151052.4477cf04b67"`
 - channels(okina): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46271
