From: "ip1981" <ip1981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Patch concurrent-extra
Date: Thu, 11 Dec 2014 13:21:47 +0000
Message-ID: <5295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5295
X-GitHub-Login: ip1981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- it works with random > 1.1 just fine, and testFramework requires > 1.1
- `block` is removed from Control.Exception

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5295
base-commit: dfbb2b37b569be6ffe697573c002c42da28f72b2
