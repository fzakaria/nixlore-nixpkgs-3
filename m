From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git-annex missing depend on a specific version of git
Date: Mon, 10 Feb 2014 18:17:39 +0000
Message-ID: <1725.c34663122@nixpkgs.nixlore.dev>
In-Reply-To: <1725@nixpkgs.nixlore.dev>
References: <1725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1725#issuecomment-34663122
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Clarification: Usually, you don't have to 'pull in' software which is just a dependency from software you want to install. This is accomplished by installing all software to /nix/store/<hash>-<name>/ and providing those paths at build-time. This way, all paths will be hardcoded in the resulting binary, allowing very flexible installs. http://nixos.org/nix/ features an easy introduction to the concept.
