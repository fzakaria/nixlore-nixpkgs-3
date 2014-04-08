From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Old PostgreSQL installations no longer work
Date: Tue, 08 Apr 2014 10:32:48 +0000
Message-ID: <2097.c39833101@nixpkgs.nixlore.dev>
In-Reply-To: <2097@nixpkgs.nixlore.dev>
References: <2097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2097#issuecomment-39833101
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't have to be called `postgres`, but on every distribution I have used, that has been the default. As the documentation says, there is a common convention to keep it as `postgres`, so I don't think we should change it.

Yes, of course I can create a new superuser, but as a NixOS user I am forced to go against the grain. It doesn't have to be that way.
