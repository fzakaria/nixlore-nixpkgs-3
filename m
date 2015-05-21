From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] new goPackage(s): pq, goquery, cascadia
Date: Thu, 21 May 2015 10:14:05 +0000
Message-ID: <7921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7921
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i've tested all 3 of them using nix-shell:

<pre>
 nix-shell -I nixpkgs=$NIXPKGS -p goPackages.pq goPackages.goquery go
</pre>

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7921
base-commit: 15faa43f1309e9d19eeb92b4051c3c979399d483
