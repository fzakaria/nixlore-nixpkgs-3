From: "eric-s-raymond" <eric-s-raymond@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cvs-fast-export: don't link against librt
Date: Sat, 29 Aug 2015 17:01:36 +0000
Message-ID: <9526.c136009612@nixpkgs.nixlore.dev>
In-Reply-To: <9526@nixpkgs.nixlore.dev>
References: <9526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9526#issuecomment-136009612
X-GitHub-Login: eric-s-raymond
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Daniel Fox Franke notifications@github.com:

> cc @eric-s-raymond who might know more about this issue.

I don't understand what the problem is here.  Are you wanting to remove -lrt
from the link flags?  If so, why? What problem does it cause.

gcc 2.17 is not yet ancient enough that I'm immediately comfortable

## removing this.
```
    <a href="http://www.catb.org/~esr/">Eric S. Raymond</a>
```
