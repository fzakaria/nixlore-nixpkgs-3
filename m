From: "sjourdois" <sjourdois@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t1utils: fixes and allow on darwin
Date: Fri, 06 Nov 2015 16:33:07 +0000
Message-ID: <10846.c154461445@nixpkgs.nixlore.dev>
In-Reply-To: <10846@nixpkgs.nixlore.dev>
References: <10846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10846#issuecomment-154461445
X-GitHub-Login: sjourdois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried 10 minutes ago, it did not… (I even just checked the 404 in my browser history).
It does now again, that’s strange but nevermind.

Thx for the platforms anyway.

kwisatz

> Le 6 nov. 2015 à 17:24, Bjørn Forsman notifications@github.com a écrit :
> 
> The download URL works fine here.
> 
> $ wget http://www.lcdf.org/type/t1utils-1.39.tar.gz
> --2015-11-06 17:22:50--  http://www.lcdf.org/type/t1utils-1.39.tar.gz
> Resolving www.lcdf.org (www.lcdf.org)... 54.86.79.210
> Connecting to www.lcdf.org (www.lcdf.org)|54.86.79.210|:80... connected.
> HTTP request sent, awaiting response... 200 OK
> Length: 175047 (171K) [application/octet-stream]
> Saving to: ‘t1utils-1.39.tar.gz’
> 
> t1utils-1.39.tar.gz                                  100%[=======================================================================================================================>] 170,94K   343KB/s   in 0,5s   
> 
> 2015-11-06 17:22:51 (343 KB/s) - ‘t1utils-1.39.tar.gz’ saved [175047/175047]
> So -1 on the change to git (which requires pulling in autoconf), but +1 for meta.platforms = all.
> 
> —
> Reply to this email directly or view it on GitHub https://github.com/NixOS/nixpkgs/pull/10846#issuecomment-154458047.
