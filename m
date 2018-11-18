From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buck: use upstream version convention
Date: Sun, 18 Nov 2018 08:59:27 +0000
Message-ID: <50566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50566
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes added in 4d1fd3775d33d5d46a8d691c4e12c7eef8fcefbd break
automated updates by moving to a custom version scheme.

This switches back to upstream versioning, while maintaining version
schema convention of `builtins.parseDrvName`.
See also issue #43717

This will help r-ryantm automated updates
```
2018-11-10T18:50:52 buck-unstable 2017-10-01 -> 2018.10.29.01
2018-11-10T18:51:02 Source url did not change.
2018-11-10T18:51:02 FAIL
```

/cc @r-ryantm ;-), @ryantm, @pSub, @matthewbauer

---
GitHub: https://github.com/NixOS/nixpkgs/pull/50566
base-commit: b586640f55bd8bdf29cff2ff9200510594831bb4
