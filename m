From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/almir: option for url prefix & minor changes
Date: Mon, 09 Feb 2015 09:58:39 +0000
Message-ID: <5554.c73482964@nixpkgs.nixlore.dev>
In-Reply-To: <5554@nixpkgs.nixlore.dev>
References: <5554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5554#issuecomment-73482964
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have similar options in other services and it makes sense to me, that
service supports exposing itself on sub URL, which apparently in some cases
is not as simple as setting some header on proxy server.
On Feb 9, 2015 10:54 AM, "Jaka Hudoklin" jakahudoklin@gmail.com wrote:

> What does it have to do with https. I need prefix, so i can put almir on
> sub URL like /backup, i know i can use different port, but i don't want to,
> because of port forwarding/firewall complications in my use case and
> because i don't want to.
> On Feb 9, 2015 7:46 AM, "Domen Kožar" notifications@github.com wrote:
> 
> > Why do you need the prefix? To setup ssl see
> > https://github.com/Pylons/waitress/blob/master/docs/index.rst#passing-the-x_forwarded_proto-header-to-set-wsgiurl_scheme
> > 
> > —
> > Reply to this email directly or view it on GitHub
> > https://github.com/NixOS/nixpkgs/pull/5554#issuecomment-73464324.
