From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pythonPackages.pelican:_Add_patch_from_upstream?= =?utf-8?q?_for_failing_tests_with=E2=80=A6?=
Date: Thu, 30 Jul 2020 21:22:54 +0000
Message-ID: <87600.c666710982@nixpkgs.nixlore.dev>
In-Reply-To: <87600@nixpkgs.nixlore.dev>
References: <87600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87600#issuecomment-666710982
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Patch also contains fixes for some other files, e.g. in custom_locale, which we are removing from tarball. But I'll use it for future, thanks!

you can also pass `includes` and `excludes` to `fetchpatch` to prune the files you don't care about.
