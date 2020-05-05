From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Get rid of go 1.13
Date: Tue, 05 May 2020 22:01:28 +0000
Message-ID: <86036.c624329844@nixpkgs.nixlore.dev>
In-Reply-To: <86036@nixpkgs.nixlore.dev>
References: <86036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86036#issuecomment-624329844
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Re: right speed - I think it's good to not keep old versions of software
> around if they're not needed for a build purpose. If we need them to build
> we need them to build, but if we don't it's not worth having Hydra build it
> even if it is technically within the support window.

Right, and I admire your determination, but maybe it would be better not to waste your precious [time](https://blog.theboringtech.io/2020/04/16/time_is_the_real_currency.html) on something that will eventually get fixed in a few week's time. And what if there are other packages (which we do not know of yet) affected by this change?
