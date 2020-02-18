From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook: upgrade cargo fetcher and cargoSha256
Date: Tue, 18 Feb 2020 01:31:25 +0000
Message-ID: <80395.c587232000@nixpkgs.nixlore.dev>
In-Reply-To: <80395@nixpkgs.nixlore.dev>
References: <80395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80395#issuecomment-587232000
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace I actually did have this script posting that comment automatically in the previous iteration, but per comment from @grahamc himself it's not necessary!

I think posting it kicks the builder to start building instantly, while otherwise it should eventually come through and do it on its own.  Let's wait and see on https://github.com/NixOS/nixpkgs/pull/80399, which has currently been open for 10 minutes with no OfBorg signs of life . . . 

EDIT: It did eventually wake up!  It took about 25 minutes; I'm guessing the comment is the difference between push-based triggering and poll-based triggering, with the latter only happening when OfBorg is actually ready to start processing.
