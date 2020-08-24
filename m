From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pythonPackages.pelican:_Add_patch_from_upstream?= =?utf-8?q?_for_failing_tests_with=E2=80=A6?=
Date: Mon, 24 Aug 2020 03:47:52 +0000
Message-ID: <87600.c678888664@nixpkgs.nixlore.dev>
In-Reply-To: <87600@nixpkgs.nixlore.dev>
References: <87600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87600#issuecomment-678888664
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In this case the latest Pelican releases drops support for Python 2.7, but never worked for nixos-20.03.
> 
> Should we still backport the patch or upgrade to the latest Pelican release?

I would say just make the changes to master, if someone opens an issue that backporting the change would be worthwhile, then we can look into it.
