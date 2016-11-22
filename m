From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] postgresql: bug fix updates for all versions
Date: Tue, 22 Nov 2016 23:19:09 +0000
Message-ID: <20638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20638
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These postgresql minor updates fix issues that can cause data corruption, which are described in the release notes. It also patches a number of other bugs reported over the last few months.

See: https://www.postgresql.org/about/news/1712/

It would be great if this can be cherry picked on `release-16.09` as well.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20638
base-commit: 38d77bc86b83f01ef6cd91fa4b6090f5373bc692
