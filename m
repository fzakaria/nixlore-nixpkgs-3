From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dlib: 19.9 -> 19.10
Date: Mon, 23 Apr 2018 17:12:08 +0000
Message-ID: <39255.c383651407@nixpkgs.nixlore.dev>
In-Reply-To: <39255@nixpkgs.nixlore.dev>
References: <39255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39255#issuecomment-383651407
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda @Mic92 the last time @ryantm attempted a package bump the same thing happened (and dlib 19.9 on nixpkgs master works perfectly fine).

IIRC @dotlambda did some investigation and found the patch which caused the issue. However I somehow forgot about this (sorry :/). In the end I'd keep this on hold until we managed to fix the build errors related to `dlib`. I **may** have a look at this tonight, but I'm not sure though....
