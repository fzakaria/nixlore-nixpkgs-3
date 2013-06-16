From: "lovek323" <lovek323@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ruby19: fix on darwin
Date: Sun, 16 Jun 2013 02:26:59 +0000
Message-ID: <635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/635
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- seems to require readline even when cursesSupport is not enabled

I couldn't get this to fail on my machine, but it may be pulling in readline support from some bizarre location.

See: http://hydra.nixos.org/build/5267739

---
GitHub: https://github.com/NixOS/nixpkgs/pull/635
base-commit: ccda14879efd818b17a0b85bb0c3a512c1ebf84d
