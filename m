From: "dasjoe" <dasjoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] release-15.09 asterisk: fix service installation and upgrade to 13.6.0
Date: Mon, 19 Oct 2015 21:08:35 +0000
Message-ID: <10486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10486
X-GitHub-Login: dasjoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cherry-pick from master.
As of today the Asterisk 13.3.2 tarball 404s, breaking the package and service in 15.09.

I propose to include Certified Asterisk releases in future stable releases, as they are made less frequently (2-4 times per year vs. every 6-8 weeks, see http://www.asterisk.org/downloads/asterisk/all-asterisk-versions)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10486
base-commit: d94b3bac850c9da289c1a92d133a9f945f65376f
