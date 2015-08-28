From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fuppes: mark as broken
Date: Fri, 28 Aug 2015 15:24:29 +0000
Message-ID: <9497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9497
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package has been broken since 2014-01-20, according to Hydra [1](https://hydra.nixos.org/build/25188337). I tried
various ad-hoc patching & adding missing dependencies, uncovering yet more
errors. Updating is also out of the question, as nixpkgs already contains the
latest version.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9497
base-commit: 93e8a121c8438f739157f819f051c2a493b9874f
