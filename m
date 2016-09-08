From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] security.hidepid: enable by default
Date: Thu, 08 Sep 2016 15:34:43 +0000
Message-ID: <18444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18444
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The description states that this feature is recommended if there is no valid reason to disable it, so our default should follow this recommendation.
Since improved security is one major achievement of 16.09 I propose to add this to 16.09.

If there are objections against making this the default, we should adjust the description.
If there are only objections against getting this into 16.09 I can rewrite to 17.03.
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

CC @joachifm @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18444
base-commit: f33c592a685d8eebcd7ea2c91fff92466fb85a49
