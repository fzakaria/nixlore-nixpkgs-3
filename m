From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mark spl as broken spl on kernel 4.7 or higher
Date: Sat, 03 Sep 2016 11:34:55 +0000
Message-ID: <18251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18251
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#18209

@shlevy [this commit](https://github.com/zfsonlinux/spl/commit/fdbc1ba99d1f4d3958189079eee9b6c957e0264b) didn't apply cleanly. would marking it broken this way be ok?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18251
base-commit: e5e45773e19e6d93943bb0b3a72ec752bd8917cc
