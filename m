From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix cairocffi build
Date: Thu, 07 Mar 2019 22:54:44 +0000
Message-ID: <56839.c470733294@nixpkgs.nixlore.dev>
In-Reply-To: <56839@nixpkgs.nixlore.dev>
References: <56839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56839#issuecomment-470733294
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu, Mar 07, 2019 at 08:37:44PM +0000, Maximilian Bosch wrote:

> > Other option -- add some backporing patch to this package, I am ok with both solutions.
> 
> Can you please be more precise in what you mean? Not sure if I understand correctly what you meant :)
> 

I mean, if you take commit, which removing 2.x support, make reversing
patch, and will support it ;)

If you want overtake cairoffi, you are welcomed -- I care about it,
because it transitive dependency of qtile.
