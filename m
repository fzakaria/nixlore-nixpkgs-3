From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fetchurl: use kernel.org cdn by default
Date: Fri, 26 Feb 2016 21:40:31 +0000
Message-ID: <13495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13495
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- use http://cdn.kernel.org/pub/ as the default mirror
  for kernel source requests.
  Discovered by browsing :
  https://www.kernel.org/introducing-fastly-cdn.html

The cdn actually has a valid ssl cert compared to http://www.all.kernel.org/pub/ which does not.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13495
base-commit: b9ab76c2b2f9f4bbd722539fbc075b7059083771
