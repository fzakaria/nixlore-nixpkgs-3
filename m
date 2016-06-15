From: "zohl" <zohl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tt-rss service: init at 16.3
Date: Wed, 15 Jun 2016 19:35:42 +0000
Message-ID: <16132.c226296006@nixpkgs.nixlore.dev>
In-Reply-To: <16132@nixpkgs.nixlore.dev>
References: <16132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16132#issuecomment-226296006
X-GitHub-Login: zohl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the manual would be the right place, but I'm also unsure whether we want an article for every small service there.

I guess it would be reasonable to create a separate section for such small services. Moreover the other contributors can also benefit from it.

> Of course it would be even better if the module could be made as self-contained as possible:

Sure thing! I didn't think about it, but since there is a way for nginx and phpfpm (not sure for the databases though) it should be definitely employed. Thanks for the idea!

> One more thing: Why did you write a derivation for the config file? 

I do not know any other way to put a file in the nix store :)
Is there a better way?

PS. Sorry for being absent, I'll fix it on the upcoming weekends.
