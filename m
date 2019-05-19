From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xinetd: exec xinetd on launch
Date: Sun, 19 May 2019 02:16:39 +0000
Message-ID: <61695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61695
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed xinetd process doesn't get exec'd on launch. exec here so the bash
process doesn't stick around.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/61695
base-commit: 2439b3049b114f6ba25e8cd5353d83e322e45c2e
