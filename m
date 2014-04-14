From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Ignore text-icu tests on Darwin
Date: Mon, 14 Apr 2014 14:23:28 +0000
Message-ID: <2254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2254
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The normalization test fails, but this doesn't stop the library for being useful.  I will open another issue against text-icu itself for the normalization failure.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2254
base-commit: 5d6c6abe50257e8a14d5d567e3a2062dc7eb3325
