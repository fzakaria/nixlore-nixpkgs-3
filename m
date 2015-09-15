From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tomahawk: 0.8.3 -> 0.8.4
Date: Tue, 15 Sep 2015 09:48:35 +0000
Message-ID: <9858.c140340300@nixpkgs.nixlore.dev>
In-Reply-To: <9858@nixpkgs.nixlore.dev>
References: <9858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9858#issuecomment-140340300
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The invocation of "nix-build -A tomahawk /home/travis/.nox/nixpkgs" failed
> The build failed due to running out of memory:
> This is not uncommon on Travis.

I ran `nox-review pr 9858` but after a long time of compiling the building unfortunately failed while attempting to retrieve `quazip-0.7.1.tar.gz`, but that's of course unrelated to the version bump.
