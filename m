From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ghcjsHEAD: upgrade ghcjs-boot packages
Date: Fri, 24 Mar 2017 10:18:27 +0000
Message-ID: <24279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24279
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TravisWhitaker @peti at LumiGuide we have some trouble with incompatible `aeson` versions between GHC and GHCJS. In https://github.com/ghcjs/ghcjs-boot/pull/41 I move the `ghcjs-boot` packages closer to the latest LTS. 

I tested it by building and running a big GHCJS app.

What do you think about this? Is it OK to merge or do you want to wait until the upstream PR is merged? (In defence of merging: I emailed Luite a week ago about upgrading `aeson` but he didn't respond. Probably because he's traveling through China according to Facebook.)

If you want to merge it it would be great if this can also be cherry-picked on `release-17.03`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24279
base-commit: f815a7697e09b0b72fe2d06fd29ae1aeee6cdb5a
