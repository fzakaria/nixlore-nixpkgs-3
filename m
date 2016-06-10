From: "Eric Merritt" <eric@merritt.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] beamPackages: update packages from Hex.pm
Date: Fri, 10 Jun 2016 13:25:39 +0000
Message-ID: <16122.patch.eeed6411ce6f@nixpkgs.nixlore.dev>
In-Reply-To: <16122@nixpkgs.nixlore.dev>
References: <16122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16122/commits/eeed6411ce6f1b9a6028dc1f521f35643bfd5901
X-GitHub-Login: ericbmerritt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pull in the latest package set from hex
---
 .../development/beam-modules/hex-packages.nix | 32321 ++++++++++------
 1 file changed, 20934 insertions(+), 11387 deletions(-)

[nixlore: this patch is 1559649 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/beam-modules/hex-packages.nix b/pkgs/development/beam-modules/hex-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/eeed6411ce6f1b9a6028dc1f521f35643bfd5901.patch
