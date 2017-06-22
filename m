From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The LLVM man pages change is miserable
Date: Thu, 22 Jun 2017 05:39:40 +0000
Message-ID: <26756.c310280897@nixpkgs.nixlore.dev>
In-Reply-To: <26756@nixpkgs.nixlore.dev>
References: <26756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26756#issuecomment-310280897
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The man pages for LLVM 4 are not build on Darwin for the stdenv, but they are otherwise.
I would also prefer not building those man pages because there's a whole lot of tiny packages that may now cause a mass-rebuild.

> so now I can't do my rust work...

Surely you can use a slightly older commit to work from.
