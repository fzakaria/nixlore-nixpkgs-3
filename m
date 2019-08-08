From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [git] pick `ssh` from `$PATH` instead of hardcoding our own (less featureful) one
Date: Thu, 08 Aug 2019 20:41:21 +0000
Message-ID: <58132.c519679621@nixpkgs.nixlore.dev>
In-Reply-To: <58132@nixpkgs.nixlore.dev>
References: <58132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58132#issuecomment-519679621
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sigrlami I'm not sure if I understand, but as long as `GIT_SSH` is set, git should use the fedora `ssh` executable instead of whatever `ssh` executable is shipped with nix.

What do you mean with "library"? git only shells out to ssh…
