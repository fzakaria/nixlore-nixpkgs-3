From: "AveryLychee" <AveryLychee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_autoUpgrade:_added_a_'dates'_option,_to_allow_you_t?= =?utf-8?q?o_switch_when_the_=E2=80=A6?=
Date: Fri, 18 Dec 2015 08:46:09 +0000
Message-ID: <11808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11808
X-GitHub-Login: AveryLychee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

…upgrade happens.

It uses the same default time as autoUpgrade did previously, so configurations that already use _'autoUpgrade.enable'_ should be fine.

(Note: most of the code here just comes from [nix-gc](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/nix-gc.nix)).

I've only tested this on my machine, so if more tests need to be done, let me know.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11808
base-commit: f77e3886c1336ad7d762b2a9a0272f92e4a2f2b0
