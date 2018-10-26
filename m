From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minor fixes in Nixpkgs stdenv docs
Date: Fri, 26 Oct 2018 08:34:47 +0000
Message-ID: <49126.c433331900@nixpkgs.nixlore.dev>
In-Reply-To: <49126@nixpkgs.nixlore.dev>
References: <49126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49126#issuecomment-433331900
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> also backported

Thanks!

Would it be beneficial if I based such changes on the oldest affected revision or on the branch of the oldest  affected still supported release instead of basing them on `master`? Then they could easily be merged forward instead of having to be cherry-picked or rebased to earlier affected revisions.
