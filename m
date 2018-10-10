From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-utils: 1.1.2 -> 1.1.3
Date: Wed, 10 Oct 2018 21:31:11 +0000
Message-ID: <48089.c428739542@nixpkgs.nixlore.dev>
In-Reply-To: <48089@nixpkgs.nixlore.dev>
References: <48089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48089#issuecomment-428739542
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48089&attempt_id=b0128ad6-77ef-4df4-9d76-9b9bfd0c6a92)

Attempted: xdg_utils

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/a7cyigv9g9ncyw7ay4cvq0rxypxzibhv-xdg-utils-1.1.3
/nix/store/a7cyigv9g9ncyw7ay4cvq0rxypxzibhv-xdg-utils-1.1.3/bin/xdg-desktop-icon: interpreter directive changed from "/bin/sh" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/sh"
/nix/store/a7cyigv9g9ncyw7ay4cvq0rxypxzibhv-xdg-utils-1.1.3/bin/xdg-desktop-menu: interpreter directive changed from "/bin/sh" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/sh"
/nix/store/a7cyigv9g9ncyw7ay4cvq0rxypxzibhv-xdg-utils-1.1.3/bin/xdg-email: interpreter directive changed from "/bin/sh" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/sh"
/nix/store/a7cyigv9g9ncyw7ay4cvq0rxypxzibhv-xdg-utils-1.1.3/bin/xdg-icon-resource: interpreter directive changed from "/bin/sh" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/sh"
/nix/store/a7cyigv9g9ncyw7ay4cvq0rxypxzibhv-xdg-utils-1.1.3/bin/xdg-mime: interpreter directive changed from "/bin/sh" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/sh"
/nix/store/a7cyigv9g9ncyw7ay4cvq0rxypxzibhv-xdg-utils-1.1.3/bin/xdg-open: interpreter directive changed from "/bin/sh" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/sh"
/nix/store/a7cyigv9g9ncyw7ay4cvq0rxypxzibhv-xdg-utils-1.1.3/bin/xdg-screensaver: interpreter directive changed from "/bin/sh" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/sh"
/nix/store/a7cyigv9g9ncyw7ay4cvq0rxypxzibhv-xdg-utils-1.1.3/bin/xdg-settings: interpreter directive changed from "/bin/sh" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/sh"
/nix/store/a7cyigv9g9ncyw7ay4cvq0rxypxzibhv-xdg-utils-1.1.3
```
