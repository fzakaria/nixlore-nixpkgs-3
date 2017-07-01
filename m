From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.codecov: init at 2.0.9
Date: Sat, 01 Jul 2017 17:05:36 +0000
Message-ID: <27018.c312443693@nixpkgs.nixlore.dev>
In-Reply-To: <27018@nixpkgs.nixlore.dev>
References: <27018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27018#issuecomment-312443693
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Its fine adding such dependencies in the same PR as separate commits

Yes, I know but I created a separate PR because I finally failed making the tests run (see the other PR).
Since I spent much time making this package work (and since there is at least one other package in nixpkgs that disables the tests because a missing dependency on this one, cf. `pkgs/development/tools/build-managers/conan/default.nix`), I felt it could be useful to open this PR to share this work. However, I won't be able to maintain it, so feel free to close the PR if you don't think it is useful.
