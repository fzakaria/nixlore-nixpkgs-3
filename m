From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LVM installer test is broken on master
Date: Sun, 09 Dec 2018 17:06:43 +0000
Message-ID: <51790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51790
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

As @pbogdan [found in staging-next](https://github.com/NixOS/nixpkgs/pull/51444#issuecomment-445407559):
> The xfsprogs update seems to break the LVM installer test. Looks to be an instance of https://bugzilla.redhat.com/show_bug.cgi?id=1575797 that's been patched in grub http://git.savannah.gnu.org/cgit/grub.git/commit/?id=cda0a857dd7a27cd5d621747464bfe71e8727fff.

failure on hydra: https://hydra.nixos.org/build/85713125

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51790
