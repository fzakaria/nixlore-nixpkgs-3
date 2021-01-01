From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pythonPackages.pelican:_Add_patch_from_upstream?= =?utf-8?q?_for_failing_tests_with=E2=80=A6?=
Date: Fri, 01 Jan 2021 00:31:28 +0000
Message-ID: <87600.c753231960@nixpkgs.nixlore.dev>
In-Reply-To: <87600@nixpkgs.nixlore.dev>
References: <87600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87600#issuecomment-753231960
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 87600` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python37Packages.pelican
- python38Packages.pelican
```
  patching file pelican/tests/output/custom/feeds/misc.atom.xml
  Reversed (or previously applied) patch detected!  Assume -R? [n]
  Apply anyway? [n]
  Skipping patch.
  1 out of 1 hunk ignored -- saving rejects to file pelican/tests/output/custom/feeds/misc.atom.xml.rej
  patching file pelican/tests/output/custom/unbelievable.html
  Reversed (or previously applied) patch detected!  Assume -R? [n]
  Apply anyway? [n]
  Skipping patch.
  1 out of 1 hunk ignored -- saving rejects to file pelican/tests/output/custom/unbelievable.html.rej
```
