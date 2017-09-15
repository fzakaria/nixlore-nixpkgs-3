From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poezio-git: init at 0.11-44-gc88459c
Date: Fri, 15 Sep 2017 22:01:33 +0000
Message-ID: <29437.c329914533@nixpkgs.nixlore.dev>
In-Reply-To: <29437@nixpkgs.nixlore.dev>
References: <29437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29437#issuecomment-329914533
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR, but:
- we typically include only a single version. If we have multiple, including development releases, there has to be a good motivation;
- this is a CLI application, and not a Python library. Therefore, it doesn't belong in `python-packages.nix` and `python-modules`. Note that the current `poezio` should be moved as well.

I'll be closing this now.
