From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-install --chroot ignored
Date: Mon, 14 Aug 2017 07:39:24 +0000
Message-ID: <28251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28251
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the runChroot code in nixos-install was removed in https://github.com/NixOS/nixpkgs/commit/d990aa716327abb018e8352dcf7ba2fcfb4fc34c

it will now try to do a full install if you run `nixos-install --chroot`

cc @copumpkin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28251
