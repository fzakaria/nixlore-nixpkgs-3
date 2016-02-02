From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Asymptote fixes
Date: Tue, 02 Feb 2016 14:35:25 +0000
Message-ID: <12767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12767
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done while working on https://github.com/NixOS/nixpkgs/pull/12368#issuecomment-178462343 because I've started fixing the wrong error ~_^. Also noticed that libOSMesa enables off-screen rendering, so I've added it to inputs.

cc @peti @7c6f434c

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12767
base-commit: b90f0116cd9581ba713cb58a5d51e5cc537795b3
