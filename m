From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Switch to kde 4.14 and remove 4.12
Date: Thu, 09 Oct 2014 12:26:57 +0000
Message-ID: <4436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4436
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This sets kde 4.14 as the default kde and removes kde 4.12.

It also removes the package akunambol, which isn't compatible with 4.14, and doesn't seem to be maintained any more.

I've been using 4.14 for a few days, and haven't encountered any problem. All packages that depend on kde have been checked with nox-review, and every one of them build, though I haven't ran them all.

Is there any more worked planned on 4.14 before we make it default?

@iElectric @vcunat @ttuegel

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4436
base-commit: 1f284665fa0fd944d331d844f3e3a10ef351a876
