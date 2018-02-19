From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_{4,5}: musl compat
Date: Mon, 19 Feb 2018 19:47:36 +0000
Message-ID: <35195.c366787612@nixpkgs.nixlore.dev>
In-Reply-To: <35195@nixpkgs.nixlore.dev>
References: <35195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35195#issuecomment-366787612
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c yes, and it's been supported and passed along... probably should have pursued it a while back.

Regarding the 5.x changes--do you mean regarding the sharing of the patch? It just seemed to have a bit less clutter, but if that makes things harder to reason about or maintain I'm happy to do something else :).

In my local tree I just copied patches everywhere :grin:.

Anyway, if that's not what you meant please clarify-- even if it's not something that needs addressing now never hurts to learn what others see as style considerations or whatnot :).
