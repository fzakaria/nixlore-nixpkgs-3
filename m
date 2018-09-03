From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vowpalwabbit: fix build against boost-python.
Date: Mon, 03 Sep 2018 17:22:18 +0000
Message-ID: <45987.c418165210@nixpkgs.nixlore.dev>
In-Reply-To: <45987@nixpkgs.nixlore.dev>
References: <45987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45987#issuecomment-418165210
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note: for some reason, boost is added to the build environment without boost-python, unless I explicitly add `python.pkgs.boost` as a dependency.

That's indeed what should be used.
