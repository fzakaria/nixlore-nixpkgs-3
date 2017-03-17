From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS image for Google Compute Engine fails to build
Date: Fri, 17 Mar 2017 01:49:56 +0000
Message-ID: <23973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23973
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I try to build the NixOS image for Google Compute Engine on
latest `nixos-unstable`, the build process errors out with complaints
about trying to create hard links to directories:
<https://gist.github.com/8573/53dfc5542f95cbf11127b6df915b7500>.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23973
