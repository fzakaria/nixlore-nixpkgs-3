From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: glibc update problem
Date: Wed, 02 Mar 2016 23:14:45 +0000
Message-ID: <13629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13629
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `nixpkgs-unstable` channel hasn't updated in more than two weeks; it is currently blocked by an issue in the Linux boot strap tools. The [log](http://hydra.nixos.org/build/32398519/nixlog/3) suggests it is a problem with a new glibc not being used properly.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13629
