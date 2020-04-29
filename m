From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS 20.03 will not power off on Ryzen 1700x
Date: Wed, 29 Apr 2020 22:37:26 +0000
Message-ID: <86360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86360
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
after running `poweroff` the screen goes black; all services stop; but the machine keeps running. Need to hold the power button to turn it completely off.

Mostly opening in the hope any other people are running into this too since upgrading to 20.03 and maybe know a way around this or know a way to debug this.

**To Reproduce**
Steps to reproduce the behavior:
1. type `poweroff`
2. machine doesn't power off

**Expected behavior**
The machine powers off

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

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
GitHub: https://github.com/NixOS/nixpkgs/issues/86360
