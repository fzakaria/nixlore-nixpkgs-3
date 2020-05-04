From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tensorflow-1: fix tensorflow-gpu-1.15.2-deps fixed-output hash
Date: Mon, 04 May 2020 16:10:43 +0000
Message-ID: <86795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86795
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I was unable to compile tensorflowWithCuda on release-20.03 with the hash in nixpkgs. This hash change fixes it. The same problem does not occur on master.

cc: @timokau @Mic92 @Ericson2314

---
GitHub: https://github.com/NixOS/nixpkgs/pull/86795
base-commit: b5c1b6b0ec6158ed8196eca492916a01e27eeda9
