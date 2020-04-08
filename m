From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [20.03] backport newer webkitgtk
Date: Wed, 08 Apr 2020 08:09:59 +0000
Message-ID: <84696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84696
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only the newest iteration of webkitgtk (2.28.x) receives security updates, we should therefor backport to the stable channel. I did attempt this a few months back, but got some build failures. It should hopefully be smoother this time around as 2.26 already contains the multi-process stuff which caused problems IIRC.

cc @worldofpeace @jtojnar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/84696
