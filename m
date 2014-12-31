From: "sepi" <sepi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Ipopt: Added an environment variable that enables building using the new GCC
Date: Wed, 31 Dec 2014 17:34:39 +0000
Message-ID: <5519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5519
X-GitHub-Login: sepi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The configure script only checks for a specific version to enable a fix in
finding cstdlib and cstring.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5519
base-commit: 502c5458656aaa5721dcdedf368bac7fe2b32249
