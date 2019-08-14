From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Use our lsb_release instead of workarounds
Date: Wed, 14 Aug 2019 18:38:19 +0000
Message-ID: <66636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66636
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We finally have a working `lsb_release` thanks to PR https://github.com/NixOS/nixpkgs/pull/64258. The issue https://github.com/NixOS/nixpkgs/issues/22729 was known since 2017!

When you search in this repo for "lsb_release", you find a lot of workarounds that are probably not needed anymore. And when there are still issues, we should solve them in our lsb_release implementation.

https://github.com/NixOS/nixpkgs/search?q=lsb_release&unscoped_q=lsb_release

I have implemented a fix for Steam (https://github.com/NixOS/nixpkgs/pull/65822).

It would be great to test and fix other applications before the next stable release of NixOS!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66636
