From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python package set: major updates
Date: Fri, 06 Apr 2018 10:03:00 +0000
Message-ID: <38483.c379208596@nixpkgs.nixlore.dev>
In-Reply-To: <38483@nixpkgs.nixlore.dev>
References: <38483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38483#issuecomment-379208596
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should I push a libgit2 update to this PR or should we move the pygit2 update to a seperate PR?

We could, or keep it for the next batch. I think it would be nice to stabilize the listed changes, but feel free to add anyway.

> Pytest-flake8 is broken due to pytest bump. See tholo/pytest-flake8#45.

That package always breaks on every update.

> Did you intentionally update python packages that are not located in pkgs/development/python-modules such as fava or home-assistant-frontend?

I did. We should also keep those updated, though maybe some should be excluded. Typically I go over the list of commits and remove commits I don't actually want. I suppose the home-assistant ones should be excluded?
