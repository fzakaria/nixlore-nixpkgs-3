From: "alciono" <alciono@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ERROR: No matching distribution found for jaraco.functools (from cheroot->fava==1.11) During FAVA install on unstable NIXOS 20.03
Date: Fri, 08 Nov 2019 04:50:59 +0000
Message-ID: <73018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73018
X-GitHub-Login: alciono
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


**To Reproduce**
1. add fava in nixos/configuration
2.  nixos-rebuild switch
3.
...
Requirement already satisfied: requests in /nix/store/712lfz54jysdpai1w84axy9nbap9vb2d-python3.7-requests-2.22.0/lib/python3.7/site-packages (from beancount>=2.1.3->fava==1.11) (2.22.0)
Requirement already satisfied: bottle in /nix/store/nk0xrx8r1kvygfngfvlsg15caaly8a3n-python3.7-bottle-0.12.17/lib/python3.7/site-packages (from beancount>=2.1.3->fava==1.11) (0.12.17)
Requirement already satisfied: pytest in /nix/store/vhxv807w90llwaq3f350f8a7wnv1zbrk-python3.7-pytest-5.2.1/lib/python3.7/site-packages (from beancount>=2.1.3->fava==1.11) (5.2.1)
Requirement already satisfied: chardet in /nix/store/6klflhqch705g792lznilv8ivdbpjydj-python3.7-chardet-3.0.4/lib/python3.7/site-packages (from beancount>=2.1.3->fava==1.11) (3.0.4)
Requirement already satisfied: more-itertools>=2.6 in /nix/store/b87s2mi4h3db15x669w86ji9byy7k7qr-python3.7-more-itertools-7.2.0/lib/python3.7/site-packages (from cheroot->fava==1.11) (7.2.0)
ERROR: Could not find a version that satisfies the requirement jaraco.functools (from cheroot->fava==1.11) (from versions: none)
ERROR: No matching distribution found for jaraco.functools (from cheroot->fava==1.11)
builder for '/nix/store/4l4vkbw7b9bnqq644mfbj28h85vyaf7l-fava-1.11.drv' failed with exit code 1
cannot build derivation '/nix/store/vn7bn5fnkn2ykiy7dv89mn8wv70rmj4q-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/lrqlysgypgxnknf5k1g1n5ahngkjmx6v-xsession.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/g5rhb1yksfc76z328xjmm3lrlgxfj9ka-nixos-system-bx27-20.03pre200231.7827d3f4497.drv': 1 dependencies couldn't be built
error: build of '/nix/store/g5rhb1yksfc76z328xjmm3lrlgxfj9ka-nixos-system-bx27-20.03pre200231.7827d3f4497.drv' failed

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.81, NixOS, 20.03pre200231.7827d3f4497 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(root): `"nixos-20.03pre200231.7827d3f4497"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73018
