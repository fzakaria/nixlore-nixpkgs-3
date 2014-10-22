From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libc: purity problems with `/bin/sh` used to implement `system(3)`
Date: Wed, 22 Oct 2014 21:05:19 +0000
Message-ID: <1424.c60155237@nixpkgs.nixlore.dev>
In-Reply-To: <1424@nixpkgs.nixlore.dev>
References: <1424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1424#issuecomment-60155237
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman but the second glibc wouldn't refer to the first one so the
first one could be garbage collected?

Wout.
(on phone, sorry for brevity)
On Oct 22, 2014 11:01 PM, "lethalman" notifications@github.com wrote:

> @wmertens https://github.com/wmertens now you have two glibc instead of
> two bash :)
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/1424#issuecomment-60154664.
