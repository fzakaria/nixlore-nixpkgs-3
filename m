From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python: change default to `python3`
Date: Fri, 21 Oct 2016 07:25:25 +0000
Message-ID: <19626.c255312774@nixpkgs.nixlore.dev>
In-Reply-To: <19626@nixpkgs.nixlore.dev>
References: <19626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19626#issuecomment-255312774
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we now make the change to Python 3, we get these extra failures
http://hydra.nixos.org/eval/1298159?compare=staging#tabs-now-fail
as well as a bunch of extra evaluation errors
http://hydra.nixos.org/jobset/nixpkgs/python3#tabs-errors

Quite some more packages need to be changed to `python2` but it is taking a lot of time. Aside from `virtualbox` I think we have all important packages covered and feel that it is at this point up to the package maintainers to make the final fixes.
