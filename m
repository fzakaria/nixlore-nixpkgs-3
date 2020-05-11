From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pythonPackages.pelican:_Add_patch_from_upstream?= =?utf-8?q?_for_failing_tests_with=E2=80=A6?=
Date: Mon, 11 May 2020 13:44:28 +0000
Message-ID: <87600.c626710776@nixpkgs.nixlore.dev>
In-Reply-To: <87600@nixpkgs.nixlore.dev>
References: <87600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87600#issuecomment-626710776
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A slight improvement would be to get the patch via `fetchpatch` like in https://github.com/NixOS/nixpkgs/blob/df81d9a41c94792e02527dc9fa105153155f2e7c/pkgs/applications/office/scribus/unstable.nix#L46

But already a big thanks for tracking this down. ;)
