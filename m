From: "Qubasa" <Qubasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linuxPackages_5_1.rtlwifi_new fails to build
Date: Mon, 23 Sep 2019 12:06:15 +0000
Message-ID: <69291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69291
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The packages rtwifi_new do not build for the 5.x Kernel. Which is a bummer because I can't use an older Kernel because of driver issues https://github.com/NixOS/nixpkgs/issues/69289

**To Reproduce**
```
boot.extraModulePackages = [ pkgs.linuxPackages_5.1.rtlwifi_new ];
boot.kernelPackages = pkgs.linuxPackages_5_1;
```
$ nixos-rebuild switch

@Mic92

---
GitHub: https://github.com/NixOS/nixpkgs/issues/69291
