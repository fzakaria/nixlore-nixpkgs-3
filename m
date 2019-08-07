From: "dingxiangfei2009" <dingxiangfei2009@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.gnu64.stdenv does not build
Date: Wed, 07 Aug 2019 18:08:15 +0000
Message-ID: <66288.c519208955@nixpkgs.nixlore.dev>
In-Reply-To: <66288@nixpkgs.nixlore.dev>
References: <66288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66288#issuecomment-519208955
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latest changes to `stdenv` is #65213, which has something to do with static libraries. Maybe it is related?

Also, sorry for not able to exactly pinpoint the source of trouble here. Mainly it is because that it seems to be hard to bisecting the commit history on `master`, where commits from the pull requests interleave a lot.
