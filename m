From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SSHGuard shows could not initialize firewall
Date: Sat, 08 Jun 2019 23:12:55 +0000
Message-ID: <62874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62874
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When the service starts, the following message is printed to the logs:

sshguard[13576]: sshg-fw-ipset: Could not initialize firewall

Blocking does not actually work. Blocked hosts can still initialize ssh connections.

### Steps to reproduce
Default sshguard config.


## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.47, NixOS, 19.03.172786.606306e0eaa (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.172786.606306e0eaa"`
 - channels(XXXX): `"nixpkgs-18.03.132444.9062afb7cb7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62874
