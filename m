From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pythondaemon: rename to pythonPackages.python-daemon
Date: Sat, 13 Oct 2018 08:17:05 +0000
Message-ID: <47897.c429521619@nixpkgs.nixlore.dev>
In-Reply-To: <47897@nixpkgs.nixlore.dev>
References: <47897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47897#issuecomment-429521619
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally we use the normalized names here in `python-packages.nix`. Doing a renaming can break things so the question is whether it is worth it. The same with using an alias.

This is a very uncommon package, so just do the rename, and drop the alias.
