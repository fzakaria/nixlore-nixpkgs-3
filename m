From: "mehlon" <mehlon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tor Browser: doesn't show search engine thumbnails
Date: Sat, 14 Mar 2020 16:57:38 +0000
Message-ID: <82594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82594
X-GitHub-Login: mehlon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Tor Browser doesn't show the thumbnail icons for search engines. 

**To Reproduce**
Steps to reproduce the behavior:
1. Select the search bar in Tor Browser.
2. Type something.

**Expected behavior**
The icons should appear as they do in Firefox on NixOS, and on Tor Browser on other platforms.

**Screenshots**
![torbrowser](https://user-images.githubusercontent.com/13736092/76686581-c648d200-661c-11ea-9419-d98869d77e32.png)


**Additional context**
Add any other context about the problem here.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/82594
