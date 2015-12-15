From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python ansible, ansible2, mygpoclient: fix platforms
Date: Tue, 15 Dec 2015 08:05:12 +0000
Message-ID: <11734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11734
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In #11572 I accidentally put the platforms that were mentioned in a list, instead of actually concatenating the two values which in fact were already lists.
fixes #11722

cc @avnik @domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11734
base-commit: 1cfb0f307007432dcbb32c3cd52106de2b9065f9
