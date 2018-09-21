From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Mark long-failing packages broken for 18.09 (2)
Date: Fri, 21 Sep 2018 15:11:20 +0000
Message-ID: <47108.c423567296@nixpkgs.nixlore.dev>
In-Reply-To: <47108@nixpkgs.nixlore.dev>
References: <47108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47108#issuecomment-423567296
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`acl2`: ACL2 devs just cut an 8.1 release a couple days ago, and @7c6f434c the commit you've designated as "8.0.post.2018.09.20" is actually after the 8.1 release. Why not just bump to 8.1? I haven't been following the build failures (sorry) but I imagine that whatever fix you needed from 531089336bb1734ff82c7b3b3fc05917451db770 is present in 8.1 as well.
