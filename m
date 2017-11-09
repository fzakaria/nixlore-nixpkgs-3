From: "gkleen" <gkleen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Postfix is currently broken
Date: Thu, 09 Nov 2017 14:20:53 +0000
Message-ID: <31442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31442
X-GitHub-Login: gkleen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Postfix 2.3.2 currently fails to build complaining about a missing library seemingly related to NIS (i'm taking this from the yp-prefix).

[Relevant Hydra build](https://hydra.nixos.org/build/63707252)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31442
