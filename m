From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.buildEnv: install out and lib outputs
Date: Fri, 08 Sep 2017 18:56:46 +0000
Message-ID: <29079.c328186678@nixpkgs.nixlore.dev>
In-Reply-To: <29079@nixpkgs.nixlore.dev>
References: <29079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29079#issuecomment-328186678
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, I see why this is a good approach. Should we then add `extraOutputsToInstall`?

Yes!

> I still don't like that people will ask questions like "I made a Python environment with Theano and it doesn't work, what's the matter?" but I don't see any better way to do it (apart from making Theano not use multiple outputs but I don't like it...).

Don't you mean another package? Theano does not have multiple outputs.
