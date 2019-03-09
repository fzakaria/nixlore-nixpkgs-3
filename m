From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix cairocffi build
Date: Sat, 09 Mar 2019 14:23:11 +0000
Message-ID: <56839.c471182013@nixpkgs.nixlore.dev>
In-Reply-To: <56839@nixpkgs.nixlore.dev>
References: <56839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56839#issuecomment-471182013
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sat, Mar 09, 2019 at 06:07:44AM -0800, Maximilian Bosch wrote:

> > I mean, if you take commit, which removing 2.x support, make reversing patch, and will support it ;)
> 
> I doubt that it'll be that easy. Python 2.x and 3.x diverge pretty much.
> 

I know. I am in middle of porting mid size project from 2.x and gevent
to 3.x and aio. Lot of pain and sorrows ;)
