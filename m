From: "svalaskevicius" <svalaskevicius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot configure systemd sleep settings
Date: Tue, 17 Sep 2019 16:24:05 +0000
Message-ID: <68974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68974
X-GitHub-Login: svalaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Cannot configure systemd sleep settings.

After my last upgrade my laptop started poweroff at nights.. where I only wanted it to suspend. I suspect this is because of the default systemd settings... but I cannot change them?

**To Reproduce**
Steps to reproduce the behavior:

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/systemd.nix#L853
https://github.com/systemd/systemd/blob/master/src/sleep/sleep.conf

**Expected behavior**
I should be able to set config values


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68974
