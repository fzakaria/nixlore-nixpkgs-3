From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: update from 3.1.0 to 3.1.2
Date: Sat, 01 Nov 2014 12:12:00 +0000
Message-ID: <4754.c61366299@nixpkgs.nixlore.dev>
In-Reply-To: <4754@nixpkgs.nixlore.dev>
References: <4754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4754#issuecomment-61366299
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test suite failure, just like in 3.1.1:
```
Testing examples for package 'base'
Testing examples for package 'tools'
  comparing 'tools-Ex.Rout' to 'tools-Ex.Rout.save' ...
452c452
< character(0)
---
> [1] "Matrix" "nlme"   "mgcv"  
856c856
< character(0)
---
> [1] "lattice"
865c865
< character(0)
---
> [1] "R (>= 2.15.1)"
Testing examples for package 'utils'
Error: testing 'utils' failed
Execution halted
```
