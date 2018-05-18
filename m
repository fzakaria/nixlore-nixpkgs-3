From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] [NOMERGE] llvm: fix cross-compilation, alternative approach
Date: Fri, 18 May 2018 01:19:09 +0000
Message-ID: <40711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40711
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be "ready" functionally (AFAIK),
but needs discussion to sort out how we want to do things.

Cleaned up version of the mess I made over on #40604 (again, sorry!)
providing a different way of reaching those goals.

Not sure if this is my preferred approach,
but hopefully is interesting and helps
move things along.

LMK what you think, thanks! :)

-----

Submitted against 'master' since that's how I developed it
and because staging would only make evaluating this more difficult.
("is build failing because of this PR or because this is staging?" :P)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40711
base-commit: 50bbc56b0bd87715bc17230365fe5eb441bfac68
