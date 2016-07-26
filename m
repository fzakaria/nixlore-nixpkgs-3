From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: su man page is from util-linux, not the su/shadow package.
Date: Tue, 26 Jul 2016 08:51:55 +0000
Message-ID: <4330.c235202355@nixpkgs.nixlore.dev>
In-Reply-To: <4330@nixpkgs.nixlore.dev>
References: <4330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4330#issuecomment-235202355
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce this:

```
~ > man su | grep shadow-utils
shadow-utils 4.2.1                        05/09/2014                                     SU(1)
~ > man su | grep util
shadow-utils 4.2.1                        05/09/2014                                     SU(1)
```
