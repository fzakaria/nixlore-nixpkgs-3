From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] eventstore: fix source hash
Date: Tue, 15 Dec 2015 05:56:03 +0000
Message-ID: <11732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11732
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix http://hydra.nixos.org/build/28872938/nixlog/2

Details:
```
From https://github.com/EventStore/EventStore
 * tag               oss-v3.0.3 -> FETCH_HEAD
Switched to a new branch 'fetchgit'
git revision is a1382252dd1ed0554ddb04015cdb2cbc1b0a65c1
git human-readable version is -- none --
Commit date is 2015-03-13 13:56:05 -0400
<3>output path ‘/...-EventStore-a138225’ has r:sha256 hash ‘1nmjf4y5v01vp115382mp9vn0678w19niyp30zlbbmpc96s77ask’ when ‘07ir6jlli2q1yvsnyw8r8dfril6h1wmfj98yf7a6k81585v2mc6g’ was expected
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11732
base-commit: a7ff459335cf4d60dd6d7f2651cad91261c6db7d
