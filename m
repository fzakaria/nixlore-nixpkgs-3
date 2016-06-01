From: "k0001" <k0001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: release-15.09: nvidia_x11_legacy340: cherry-pick 89a153dd094ff75b6d0e0fc52cc48ac185c97a10
Date: Wed, 01 Jun 2016 21:39:19 +0000
Message-ID: <15909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15909
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `linuxPackages_4_3.nvidia_x11_legacy340` present in the `15.09` channel doesn't build  as of today (91371c2bb6e20fc0df7a812332d99c38b21a2bda). Cherry picking 54d342add8ab512c5650e1b2da25708622dd327d solves the problem. 

I don't submit a pull-request against the `release-15.09` branch because it seems to be out-of-sync with 91371c2bb6e20fc0df7a812332d99c38b21a2bda (which is what I get as the 15.09 release with `nix-channel --update`).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15909
