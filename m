From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Create a networking.proxy option
Date: Wed, 19 Nov 2014 23:14:08 +0000
Message-ID: <5058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5058
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following the discussion from #5021

Code:
- obsolete the nix.proxy option
- add the networking.proxy option
- open a default no_proxy environment variable
- add a rsync option

Tests:
- Manual tests ok.
- Automatic tests added and ok

Note:
Code rebased to the latest code.
I do not know if it's a good idea.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5058
base-commit: 92448fb3ae608c8236140a13cbff635a9133dc86
