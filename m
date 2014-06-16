From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] locate service: allow customisation
Date: Mon, 16 Jun 2014 17:10:01 +0000
Message-ID: <2963.c46206231@nixpkgs.nixlore.dev>
In-Reply-To: <2963@nixpkgs.nixlore.dev>
References: <2963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2963#issuecomment-46206231
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it makes for a cleaner user config, allows us to do error checking, such as checking if a user exists (although none is implemented at the moment) and allows us to split up documentation for each flag.

So no, it's not necessary and it would certainly work to just use `extraFlags` but I find it nicer this way. If you have strong feelings about it then I can just make it `extraFlags` of course.
