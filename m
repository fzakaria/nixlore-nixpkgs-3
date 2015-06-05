From: "benmont" <benmont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] youtube-dl: remove unnecessary pandoc dependency
Date: Fri, 05 Jun 2015 04:04:10 +0000
Message-ID: <8184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8184
X-GitHub-Login: benmont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per upstream developer [1], pandoc is not needed for users or developers; only for generating the manpage/README. The manpage/README is pre-generated, so this dependency is just adding a lot of bloat for no reason.

[1] https://github.com/rg3/youtube-dl/issues/581

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8184
base-commit: a84e6336bd185238d47ea94895660d49149559d5
