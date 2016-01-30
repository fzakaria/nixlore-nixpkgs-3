From: "simonvandel" <simonvandel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sundtek: 2015-12-12 -> 2016-01-26 + service change
Date: Sat, 30 Jan 2016 19:14:25 +0000
Message-ID: <12699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12699
X-GitHub-Login: simonvandel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- There is no need for hydra to build this, hence preferLocal
- service change: do not hardcode a wait time of 5 seconds

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12699
base-commit: f8c1d61f12ed9eb80065ff8a36d3736dff8c8351
