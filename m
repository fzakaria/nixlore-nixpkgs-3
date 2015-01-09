From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request for Zoneminder
Date: Fri, 09 Jan 2015 20:18:19 +0000
Message-ID: <5005.c69392500@nixpkgs.nixlore.dev>
In-Reply-To: <5005@nixpkgs.nixlore.dev>
References: <5005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5005#issuecomment-69392500
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wwat wrote (pasted from obsolete issue #5575):

> @bjornfor 1.28.0 and I already fixed that polkit store path issue on one of my systems.

Ok. Me too. Here is my ugly WIP branch (may be rebased at any time): https://github.com/bjornfor/nixpkgs/commits/zoneminder3

> My latest
> issue is that zoneminder returns for zmc -m 1 the exit status 11 (and I haven't looked at what it
> means yet). I do think it's rather bad for an application to exit without a good reason (and listing
> that reason).

I agree.
