From: "victoredwardocallaghan" <victoredwardocallaghan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libraries/libbladeRF: Fix documentation build
Date: Sun, 25 Jan 2015 18:03:41 +0000
Message-ID: <5958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5958
X-GitHub-Login: victoredwardocallaghan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Documentation is built with pandoc using some bash script. We
needed to fixup the shebang for it to correctly build.

Signed-off-by: Edward O'Callaghan eocallaghan@alterapraxis.com

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5958
base-commit: f4c2ded737dcf4abe3170c0e1335b3e5e155c1ba
