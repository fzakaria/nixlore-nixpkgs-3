From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] WIP: splitting packages into multiple outputs
Date: Wed, 28 Oct 2015 20:02:29 +0000
Message-ID: <7701.c151973843@nixpkgs.nixlore.dev>
In-Reply-To: <7701@nixpkgs.nixlore.dev>
References: <7701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7701#issuecomment-151973843
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lots of things have been fixed, especially in stuff that my system depends on transitively, but there are certain to be some breakages left even at the point of merging to staging/master. I think it will be good time to talk about this and test in a few weeks, i.e. around NixCon.

I assumed that before staging this, we should agree on what to do with gcc-5 #7807 (also discussed on a few other places). That's the version I was testing this branch with at least; it probably wouldn't be difficult to port it back to 4.9, though.
