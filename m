From: "chaoflow" <chaoflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pure Python Proposal: add --no-deps to builder and set allow-hosts=None
Date: Wed, 28 Nov 2012 12:04:25 +0000
Message-ID: <185.c10800210@nixpkgs.nixlore.dev>
In-Reply-To: <185@nixpkgs.nixlore.dev>
References: <185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185#issuecomment-10800210
X-GitHub-Login: chaoflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Peter Simons notifications@github.com writes:

> > PyCurl builds after moving the preConfigure command into the
> > install-Command, I suppose we lost preConfigure and postConfigure
> > in 74d963c, do we need them?
> 
> I think we do. All other builders in Nixpkgs (that I know of) support
> these mechanisms. It would be bad for Python to be the only exception.

Full agreement.

## 

Florian Friesdorf flo@chaoflow.net
  GPG FPR: 7A13 5EEE 1421 9FC2 108D  BAAF 38F8 99A3 0C45 F083
Jabber/XMPP: flo@chaoflow.net
IRC: chaoflow on freenode,ircnet,blafasel,OFTC
