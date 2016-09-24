From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Miscellaneous: Don't use mkEnableOption
Date: Sat, 24 Sep 2016 23:53:50 +0000
Message-ID: <18803.c249394085@nixpkgs.nixlore.dev>
In-Reply-To: <18803@nixpkgs.nixlore.dev>
References: <18803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18803#issuecomment-249394085
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jagajaga 

>  this function makes code better and easier to read.

This is a very subjective statement, having enable options the only ones declared in a different manner can be "worse" and "harder" to read for some, as modules declaration lose uniformity.

> If it's hard for you to use it -- don't use it
> 
> This proposal is bad and I would like to reopen #18526 and merge it.

This 2 affirmations sounds a bit contradictory, it is ok to not use `mkEnableOption` but you want to make `mkEnableOption` used in all modules?
