From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pythonPackages.pelican:_Add_patch_from_upstream?= =?utf-8?q?_for_failing_tests_with=E2=80=A6?=
Date: Sun, 23 Aug 2020 18:16:55 +0000
Message-ID: <87600.c678806902@nixpkgs.nixlore.dev>
In-Reply-To: <87600@nixpkgs.nixlore.dev>
References: <87600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87600#issuecomment-678806902
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A new pelican version has been released recently, but for nixos-20.03 this PR is still relevant.
> 
> @dashmoho would it be ok if I created a backport PR for your patches?

as long as the new version doesn't introduce any regressions. It's fine to backport package updates (generally patch and minor versions, if the package follows semver)
