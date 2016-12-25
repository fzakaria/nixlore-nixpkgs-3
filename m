From: "psychomario" <psychomario@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.voltron: init at 0.1.7
Date: Sun, 25 Dec 2016 13:30:06 +0000
Message-ID: <21398.c269122817@nixpkgs.nixlore.dev>
In-Reply-To: <21398@nixpkgs.nixlore.dev>
References: <21398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21398#issuecomment-269122817
X-GitHub-Login: psychomario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've noticed some inconsistencies in the way `-` are handled in package names. For example, [`pytest-mock` has the `-`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/python-packages.nix#L5050), but [`pytestpep8` does not](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/python-packages.nix#L5072).

Which is the preferred method which I should apply to `requests-unixsocket` and `Flask-RESTful`?
