From: "fazo96" <fazo96@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: aircrack-ng: "airmon-ng start" complains that "iw" is not available
Date: Thu, 17 Sep 2015 13:56:11 +0000
Message-ID: <9901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9901
X-GitHub-Login: fazo96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I installed `aircrackng` from `configuration.nix` and it complains that `iw` is not avaiable while it is.

Steps to reproduce:
1. install `aircrackng` either from `nix-env` or `configuration.nix`
2. run `sudo airmon-ng start wlp3s0` (replace wlp3s0 with your wireless interface name, you can see a list by running `airmon-ng`)
3. see that it complains that it can't do that because `iw` is missing, then run `iw` to prove that it's not

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9901
