From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tor: Service does not start
Date: Sat, 21 Apr 2018 01:08:39 +0000
Message-ID: <39290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39290
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Tor.service does not start. Request repeated too quickly.
`tor.service: Service hold-off time over, scheduling restart.`
`tor.service: Scheduled restart job, restart counter is at 5.`
`Stopped Tor Daemon.`
`tor.service: Start request repeated too quickly.`
`tor.service: Failed with result 'exit-code'.`
`Failed to start Tor Daemon.`


### Steps to reproduce
Install TOR, enable the daemon. (In my case, the client too)

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0, NixOS, 18.09pre135256.6c064e6b1f3 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos-18.09pre135256.6c064e6b1f3, nixpkgs-18.09pre137724.0e09510b0b0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39290
