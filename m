From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python package set: major updates
Date: Fri, 06 Apr 2018 10:58:01 +0000
Message-ID: <38483.c379220015@nixpkgs.nixlore.dev>
In-Reply-To: <38483@nixpkgs.nixlore.dev>
References: <38483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38483#issuecomment-379220015
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it would be nice to stabilize the listed changes

I don't get what you mean.
The updated `pygit2` version requires an updated `libgit2`. Therefore I think the easiest thing to do is putting the `pygit2` update into a seperate PR.

> I suppose the home-assistant ones should be excluded?

Not necessarily. I usually update the frontend when I updae Home Assistant, but it doesn't hurt if it is updated seperately.
