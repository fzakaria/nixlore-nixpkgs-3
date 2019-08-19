From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking issue for Raspberry Pi 3B+ and the latest kernel
Date: Mon, 19 Aug 2019 18:59:23 +0000
Message-ID: <66960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66960
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Using `linuxPackages_latest` with the current (as of 2018/08/19) sd images will not output to HDMI. Using the default kernel, 4.19, work.

See also:

 * https://logs.nix.samueldr.com/nixos-aarch64/2019-08-19#1566239909-1566240443;
 * https://nixos.wiki/wiki/NixOS_on_ARM/Raspberry_Pi#Raspberry_Pi_3B.2B_HDMI_output_issues

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66960
