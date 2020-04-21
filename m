From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Touchpad broken in mysterious ways on 20.03
Date: Tue, 21 Apr 2020 18:46:27 +0000
Message-ID: <85707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85707
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The touchpad is broken in multiple ways:
- The vertical dpi is *very* low compared to the horizontal dpi
- rolling back and forth again appears to temporarily fix the problems until I reboot, except the dpi is maybe slightly lower than it used the be
- clicking while resting a finger on the touchpad registers as a right click (as in, two finger clicking is too active)

**To Reproduce**
Steps to reproduce the behavior:
1. Have my laptop
2. Try to move the mouse

Configs: jakobrs/nixos-configuration@13b163d (before), jakobrs/nixos-configuration@c97b111 (after)

**Expected behavior**
Nothing changing.

**Additional context**
It's an AlpsPS/2 ALPS GlidePoint device, on a Lenovo Yoga 500-14ISK. Also, the kernel version is different: 5.6.4 contra 5.6.5.

**Notify maintainers**
There's no `meta.maintainers` list.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.5, NixOS, 20.03.1418.5272327b81e (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.03.1422.1e90c46c2d9, nixos-19.09-19.09.2426.9237a09d8ed, nixos-unstable-20.09pre222244.22a3bf9fb9e, nixos-unstable-small-20.09pre222254.77cb7ad618a"`
 - channels(jakob): `"nixpkgs-20.09pre221814.10100a97c89"`
 - nixpkgs: `/home/jakob/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: 
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85707
