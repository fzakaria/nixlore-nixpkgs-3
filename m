From: "chaoflow" <chaoflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pure Python Proposal: add --no-deps to builder and set allow-hosts=None
Date: Thu, 29 Nov 2012 10:13:21 +0000
Message-ID: <185.c10841611@nixpkgs.nixlore.dev>
In-Reply-To: <185@nixpkgs.nixlore.dev>
References: <185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185#issuecomment-10841611
X-GitHub-Login: chaoflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cillianderoiste notifications@github.com writes:

> I've checked the hydra build logs for the list of jobs which fail in
> python-rework but aren't in trunk:
> https://gist.github.com/4157564#gistcomment-609619
> 
> I don't see any python related breakage there.

Well, the one that needed preConfigure should still be broken, as I only
reverted your commit, but failed to deliver the preConfigure fix in
buildPythonPackage.

## 

Florian Friesdorf flo@chaoflow.net
  GPG FPR: 7A13 5EEE 1421 9FC2 108D  BAAF 38F8 99A3 0C45 F083
Jabber/XMPP: flo@chaoflow.net
IRC: chaoflow on freenode,ircnet,blafasel,OFTC
