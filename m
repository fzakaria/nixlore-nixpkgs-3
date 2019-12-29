From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rubyPackages: update
Date: Sun, 29 Dec 2019 14:30:15 +0000
Message-ID: <76595.c569510698@nixpkgs.nixlore.dev>
In-Reply-To: <76595@nixpkgs.nixlore.dev>
References: <76595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76595#issuecomment-569510698
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I read that they are shipping the gem with libv8 pre-compiled for most
> platforms. Potentially we just have to patchelf the binary but I
> haven't checked if it's true.

I'd much rather build from source if possible.  I wonder how feasible it
would be.  It would be a shame to rely on unauditable binaries.  (That
might be fine for people using Bundix in their applications, but I think
we should try to avoid them in Nixpkgs.)
