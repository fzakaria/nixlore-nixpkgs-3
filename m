From: "volth" <volth@volth.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] treewide: name -> pname (easy cases) (#66585)
Date: Sun, 18 Aug 2019 10:47:03 +0000
Message-ID: <66822.patch.46420bbaa3f8@nixpkgs.nixlore.dev>
In-Reply-To: <66822@nixpkgs.nixlore.dev>
References: <66822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66822/commits/46420bbaa3f8f79ce7b9ee68e98eba1f7bce2db6
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

treewide replacement of

stdenv.mkDerivation rec {
  name = "*-${version}";
  version = "*";

to pname
---
[nixlore: this commit changes 4616 files, too many to show as a patch.]

The whole patch: https://github.com/NixOS/nixpkgs/commit/46420bbaa3f8f79ce7b9ee68e98eba1f7bce2db6.patch
