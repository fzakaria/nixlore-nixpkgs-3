From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] fleet, panamax: remove
Date: Fri, 04 May 2018 22:40:30 +0000
Message-ID: <39991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39991
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Close #39007.  `fleet` is deprecated and unmaintained upstream. `panamax` is broken and depends on `fleet`. Remove packages, modules and tests.

/cc maintainers @cstrahan @jgeerds @offlinehacker @matejc

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39991
base-commit: 97ca2f5d58cd96e9d27975c78d3801ef168ac093
