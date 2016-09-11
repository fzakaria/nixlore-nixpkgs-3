From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghcWithHoogle broken
Date: Sun, 11 Sep 2016 14:59:52 +0000
Message-ID: <17540.c246184692@nixpkgs.nixlore.dev>
In-Reply-To: <17540@nixpkgs.nixlore.dev>
References: <17540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17540#issuecomment-246184692
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti fyi I’ve been looking into hoogle5 on the Saturday of MuniHac, but it’s not yet in a workable state. The version 5 apparently doesn’t support merging of the binary databases anymore, so that part of the toolchain will have to be adjusted.

I can paste my changes so far somewhere if someone wants to look into it.
