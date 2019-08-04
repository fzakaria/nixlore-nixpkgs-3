From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crawl: use static config for data files
Date: Sun, 04 Aug 2019 20:16:44 +0000
Message-ID: <65494.c518032954@nixpkgs.nixlore.dev>
In-Reply-To: <65494@nixpkgs.nixlore.dev>
References: <65494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65494#issuecomment-518032954
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Yes, relative to the CWD when it was executed (not where the binary itself lives, which would have also solved the problem).
> > 
> > 
> > So I guess it would be okay to do this for linux also?
> 
> Ok, i've removed the conditional check for `darwin` on this as well. I don't have a great way to check this on linux (no linux box), but perhaps i can grab a docker image or something to test it.

I'm using NixOS so I can test for you :+1:
