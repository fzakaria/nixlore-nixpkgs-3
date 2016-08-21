From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zathura packages are organized confusingly
Date: Sun, 21 Aug 2016 19:43:43 +0000
Message-ID: <17787.c241277382@nixpkgs.nixlore.dev>
In-Reply-To: <17787@nixpkgs.nixlore.dev>
References: <17787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17787#issuecomment-241277382
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I must say I haven't had an issue with Zathura. I've just installed `zathura` and expected it to work -- that's what actually happened.

We can change `zathura`'s `name` to `zathura-with-plugins` (similar to `rxvt-unicode-with-xxx` and some other packages). Don't change attribute path, though.
