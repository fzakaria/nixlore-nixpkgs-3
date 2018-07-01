From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Upgrade to Ceph 13
Date: Sun, 01 Jul 2018 00:20:48 +0000
Message-ID: <42830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42830
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ceph 13.2.0 stable has been released, would be cool to have it in nixpkgs soon.

I have it working locally with two caveats:

* Had to disable the new dashboard (`"-DWITH_MGR_DASHBOARD_FRONTEND=OFF"`)
* Had to disable `spdk` (`"-DWITH_SPDK=OFF"`)

I don't have time to PR my changes right now, and I had also made some modifications on top of Ceph 12 before which makes it slightly more effort, but I just wanted to already put out here that I have the build working and tested.

So please, ping me if you want to work on this so that you don't need to re-do work I've already done.

CC @lejonet @krav because you have made PRs for Ceph in the past and may be interested.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42830
