From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mesos-dns: Update to newer commit
Date: Sun, 15 Mar 2015 21:08:17 +0000
Message-ID: <6822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6822
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Notable upstream changes:
- Support for multiple ports per task
- Records generated for mesos master nodes
- SRV records resolve to hostnames rather than IPs
- Query handling is now properly case-insensitive
- Better AAAA record handling

[https://reviewable.io/review_button.png](https://reviewable.io/reviews/nixos/nixpkgs/6822)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6822
base-commit: ef95600372bfd43d2a6bb884db3bdba7c7eb24da
