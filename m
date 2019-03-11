From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pantheon not working
Date: Mon, 11 Mar 2019 02:28:54 +0000
Message-ID: <57327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57327
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I've tried several times in the past to get pantheon working, to no avail.

Until this morning, I booted to a very old generation and was pleasantly surprised with a working installation of Pantheon. Once I rebooted, booting into the same generation, it no longer worked.

Every time I've attempted to boot Pantheon, except for that one time this morning, I am greeted by a black/light-gray screen, a cursor, and nothing else.

I've shrunk down my config to the smallest I could reasonably make it, and the problem has not gone away. I don't have any other hardware to test this on.

### Steps to reproduce
1. `sudo nixos-rebuild boot` using my [configuration.nix](https://gist.github.com/aaronjanse/28d72b1f91afaa4a728df7e13ac88899)
2. Boot into generation
3. Enter password into login manager
4. Say hello to a black/gray screen, cursor, and nothing else.



## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.105, NixOS, 19.03.git.72ad05b (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(ajanse): `"nixos-19.03beta171547.72ad05bfc06"`
 - channels(root): `"nixos-19.03beta171547.72ad05bfc06"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


[configuration.nix](https://gist.github.com/aaronjanse/28d72b1f91afaa4a728df7e13ac88899)

[/var/log/lightdm/seat0-greeter.log](https://gist.github.com/aaronjanse/9a446ce47d0ba5b6e7024b514c43b649)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57327
