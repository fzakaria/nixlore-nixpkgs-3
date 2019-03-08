From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [18.09] fix buildbot
Date: Fri, 08 Mar 2019 14:10:52 +0000
Message-ID: <56447.c470941006@nixpkgs.nixlore.dev>
In-Reply-To: <56447@nixpkgs.nixlore.dev>
References: <56447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56447#issuecomment-470941006
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl is `sqlalchemy_migrate` also broken on 19.03 in version 0.12.0? It seems that some version update broke the tests (again).
I can have a look at it.

Last successful build 2018-10-13 17:57:56 	This build 2018-10-18 14:29:23 
It is broken since almost 5 months and not really a "random fail", right?
