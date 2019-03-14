From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liberation_ttf: 2.00.4 -> 2.00.5
Date: Thu, 14 Mar 2019 00:36:54 +0000
Message-ID: <57604.c472659306@nixpkgs.nixlore.dev>
In-Reply-To: <57604@nixpkgs.nixlore.dev>
References: <57604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57604#issuecomment-472659306
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was wondering-- our use of outputHash style here seems .. fragile?
> 
> Not entirely surprised the hash is different, the two main dependencies here are fontforge and fonttools and I'm on much newer fontforge and slightly newer fonttools (former is chasing git, latter I will make a PR for soon oops).
> 
> Fixing the hash is easy enough, but that doesn't seem like the right answer.
> If we're fetching the fonts maybe we should just grab the prebuild files instead?
> 
> Previously: #51331 and its successor #51956
> 
> cc @worldofpeace as involved with those (along with a certain @dtzWill character... :))

I feel like we should prefer a source build, but if there's limitations that we can't work around easily it's not worth it.

###### (good to see that certain character back with an update btw :smile: )
