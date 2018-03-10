From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: 1.4.4 -> 1.4.5
Date: Sat, 10 Mar 2018 09:38:49 +0000
Message-ID: <36682.c372017061@nixpkgs.nixlore.dev>
In-Reply-To: <36682@nixpkgs.nixlore.dev>
References: <36682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36682#issuecomment-372017061
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Michael Raskin <notifications@github.com> writes:
> On the other hand, SBCL is quite friendly to automated updates, after
> all, `meta.updateWalker=true;` was enough to make `update-walker`
> update the version in the rare cases when @tohl didn't submit a patch
> before I remembered to do updates…

is it described somewhere, how to do these updates?

there doesn't seem to be many packages with updateWalker=true.  Could it
be used for more packages?
