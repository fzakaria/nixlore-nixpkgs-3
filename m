From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Microsoft Teams shows blank window
Date: Wed, 06 May 2020 08:05:52 +0000
Message-ID: <87069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87069
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I run `teams` under Gnome3 Wayland. It takes a while and then shows a blank window.

**To Reproduce**
1. Run Gnome in Wayland (didn't try anything else)
1. nix-shell -p teams --run teams

Note that the web interface works in Chrome, and other X11 apps work fine. The `teams` command shows no output, runs teams in the background and exits

**Notify maintainers**
@liff 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/87069
