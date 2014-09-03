From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add cross-compilation support for go compiler
Date: Wed, 03 Sep 2014 18:48:00 +0000
Message-ID: <3603.c54346406@nixpkgs.nixlore.dev>
In-Reply-To: <3603@nixpkgs.nixlore.dev>
References: <3603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3603#issuecomment-54346406
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @7c6f434c Speaking anecdotally, I didn't notice much of a difference in build time - the initial compilation & test pass comprises most of the build time from what I can tell. I can `time` the two if you'd like real numbers.

I don't want real numbers, I want @viric to say if always doing this is
a good idea (I am not a Golang user).

I just wanted to make sure it is not a 2× slowdown first (if it were, 
it would have to be optional and no second opinions would be needed).
