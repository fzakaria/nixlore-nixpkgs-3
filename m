From: "michas2" <michas2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kubernetes support is missing some documentation
Date: Sun, 22 Apr 2018 08:39:07 +0000
Message-ID: <39327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39327
X-GitHub-Login: michas2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Setting up a local kubernetes cluster is easy using `services.kubernetes.roles = ["master" "node"];`.
However if I want to build a "real" cluster with master and node on different hosts it is unclear, how this setup is intended to be configured.

@steveeJ suggested adding some documentation, maybe as part of the nixpkgs manual. (Adding some examples on the wiki would probably be fine for me, too.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39327
