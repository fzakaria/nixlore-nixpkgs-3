From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix getopt path on darwin for password-store
Date: Thu, 29 May 2014 16:47:59 +0000
Message-ID: <2791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2791
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Silly brew returns the prefix for any package whether or not it's installed. nix getopt should always be in the path here.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2791
base-commit: 1905e054c1b01f9bcd2a327326bdea9966457fbd
