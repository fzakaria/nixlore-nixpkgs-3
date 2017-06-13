From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Speed up parsing @args.rsp compiler arguments
Date: Tue, 13 Jun 2017 14:18:24 +0000
Message-ID: <26554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26554
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Improves upon #25205.

https://gist.github.com/pbogdan/9d6986bf931b58a70d75e14eb40ee8a1 parsing time is
reduced from one minute to one second.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26554
base-commit: 04d4d14d6d1662526a42234f4500f1161cb7936d
