From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] line-awesome: init at 1.3.0
Date: Wed, 15 Apr 2020 15:46:58 +0000
Message-ID: <83537.c614119408@nixpkgs.nixlore.dev>
In-Reply-To: <83537@nixpkgs.nixlore.dev>
References: <83537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83537#issuecomment-614119408
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I think #83028 could be modeled after this PR. Documentation would be great! Are you up to writing that? I think the ´fetchX` functions are pretty much just intended to be used as part of a package, but never as *the* top-level package.

If you feel up to it, you could write some documentation. We can then look for some people who have contributed `fetchzip` derivations in the past and ping them, as they might have had reasons for that (though I can't think of any). After giving them some time to respond, we could go forward and hopefully have one less "gray area" in nixpkgs :)
