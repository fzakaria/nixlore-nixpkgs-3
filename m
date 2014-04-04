From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrade Glibc to 2.19
Date: Fri, 04 Apr 2014 09:25:13 +0000
Message-ID: <1840.c39546447@nixpkgs.nixlore.dev>
In-Reply-To: <1840@nixpkgs.nixlore.dev>
References: <1840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1840#issuecomment-39546447
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the branch is mergeable now. If noone steps in, I expect to merge roughly in 8 hours.
- Not finished yet: a few thousand darwin builds, and kdevelop+calligra on i686. I don't think these should block merging to master.
- New failures: IMHO the only significant problem is atlas failing on x86_64-linux, but this error does look transient. (Would someone try to restart it?) Even ghc built fine on i686-linux.

http://hydra.nixos.org/eval/1092833?compare=1092536
