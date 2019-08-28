From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evtest-qt: use qt5's mkDerivation
Date: Wed, 28 Aug 2019 12:47:01 +0000
Message-ID: <67614.c525729337@nixpkgs.nixlore.dev>
In-Reply-To: <67614@nixpkgs.nixlore.dev>
References: <67614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67614#issuecomment-525729337
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 
> 
> > > Do you use wayland @alexarice?
> > 
> > 
> > yes, I thought this could be the problem, can root not connect to wayland?
> 
> Indeed, I believe that is the cause of your issue.

I've only ever used this to check controller input, and I can see that without root. Is it something that is fixable/ worth trying to fix?
