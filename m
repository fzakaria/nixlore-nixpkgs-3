From: "mehlon" <mehlon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tor Browser: poorly readable fonts
Date: Sat, 14 Mar 2020 17:42:49 +0000
Message-ID: <82600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82600
X-GitHub-Login: mehlon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The fonts in the Tor Browser are harder to read and don't look as good as in Firefox.

**To Reproduce**
Steps to reproduce the behavior:
1. Open duckduckgo.com on both Firefox and Tor Browser.
2. Compare which one looks better.

**Expected behavior**
Tor Browser should have good readable fonts by default, like on Firefox.

**Screenshots**
Firefox on NixOS:
![nixos at DuckDuckGo - Mozilla Firefox](https://user-images.githubusercontent.com/13736092/76687299-ea0f1680-6622-11ea-9d05-1db726bf04a5.png)
Tor Browser on NixOS:
![nixos at DuckDuckGo - Tor Browser](https://user-images.githubusercontent.com/13736092/76687304-f004f780-6622-11ea-82cc-2c80082b3c96.png)


**Additional context**
The default font on Firefox appears to be DejaVu Serif 16, whereas Tor Browser has Arimo 16.
The fonts for Tor Browser look good on Windows and on [Tails](https://tails.boum.org/). I didn't check which fonts they use by default.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.23, NixOS, 20.03beta448.1f99fd2fdbe (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-20.03beta570.730453919bd, u-20.09pre216928.991bbef6835"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82600
