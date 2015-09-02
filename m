From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scilab-bin: init at 5.5.2
Date: Wed, 02 Sep 2015 15:39:46 +0000
Message-ID: <9499.c137137278@nixpkgs.nixlore.dev>
In-Reply-To: <9499@nixpkgs.nixlore.dev>
References: <9499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9499#issuecomment-137137278
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed, 02 Sep 2015 08:17:52 -0700
lethalman notifications@github.com wrote:

> It's ok for me, the fact that it's called `scilab-bin` should be
> quite clear it's not built by nix.

Alright :).  It's possibly that less heavy-handed patching of the
shared objects would suffice -- might not need to patch them all --
but I'm not sure I know how to test all of them manually.

Also, if the jdk expression exports a classpath variable so that I
don't have to list the lib/openjdk/... paths manually, please let me
know!  I didn't see one.

Thanks.
