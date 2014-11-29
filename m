From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cairo: fix segfault until upstream does a new release
Date: Sat, 29 Nov 2014 07:34:54 +0000
Message-ID: <5175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5175
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.14.0 segfaults during certain renders, notably Racket's build. Upstream has a fix, but no release yet, so we could include the patch manually until then.

See https://github.com/NixOS/nixpkgs/issues/5173 for the Racket build issue and why we might wanna use this patch.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5175
base-commit: 88d4ae98ae6f8043572a2afc0b21f33bbaab532c
