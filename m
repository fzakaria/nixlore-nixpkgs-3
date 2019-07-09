From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: problem with gpg-connect-agent
Date: Tue, 09 Jul 2019 08:22:17 +0000
Message-ID: <64472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64472
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

[rndd@core:~]$ su
Password:
gpg-connect-agent: failed to create temporary file '/roo
gpg-connect-agent: can't connect to the agent: No such f
gpg-connect-agent: error sending standard options: No ag

### Steps to reproduce

  1  type "su" in console
  2 enter your root pass
  3  profit

my system config https://github.com/rndd-AK/configs_for_Acer_Swift_SF113-31_V1.13/tree/master/nixos
other configs are default

## Technical details

[rndd@core:~]$ nix-shell -p nix-info --run "nix-info -m"

    system: "x86_64-linux"
    host os: Linux 5.1.14, NixOS, 19.09pre183832.20b993ef2c9 (Loris)
    multi-user?: yes
    sandbox: yes
    version: nix-env (Nix) 2.2.2
    channels(root): "nixos-19.09pre183832.20b993ef2c9"
    channels(rndd): ""
    nixpkgs: /nix/var/nix/profiles/per-user/root/channels/nixos

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64472
