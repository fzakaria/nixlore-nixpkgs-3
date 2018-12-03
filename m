From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libffi: swap src URL from FTP to HTTPS
Date: Mon, 03 Dec 2018 22:12:31 +0000
Message-ID: <51478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51478
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

HTTPS is never worse and often better than FTP, since it's faster, more secure,
and more likely to be accessible through firewalls.

This does not change the tarball sha, as confirmed by `nix-prefetch-url`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/51478
base-commit: aad3176fc3764be2b48a4bbf7feb31f10ad0eec6
