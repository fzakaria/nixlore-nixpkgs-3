From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/ssh: don't accept ssh-dss keys
Date: Tue, 07 Apr 2020 13:11:33 +0000
Message-ID: <84602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84602
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These have been deprecated long enough.  I think this default was even
made non-functional by 2337c7522af3b186d4d7ecefe9e19c33aafc6626.  But
it's still a scary thing to see there.

cc @zimbatm @yorickvP

---
GitHub: https://github.com/NixOS/nixpkgs/pull/84602
base-commit: d7b98129fea1ed08a645096b16c424e3cabf77e5
