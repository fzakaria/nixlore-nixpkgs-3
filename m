From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Handbrake 0.9.9
Date: Sun, 18 May 2014 08:09:10 +0000
Message-ID: <2487.c43433965@nixpkgs.nixlore.dev>
In-Reply-To: <2487@nixpkgs.nixlore.dev>
References: <2487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2487#issuecomment-43433965
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wmertens: Yes, if the patches in the dependencies were off by default, that would make it easier/safer to merge, IMHO. But then, is it worth moving the patches out of the handbrake expression and into the separate dependencies? I guess it would also be possible to pre-download (with fetchurl) all the stuff that handbrake wants and just let it build everything locally. That would make merging a no-brainer, I think.

I don't really know what's best here... I don't know these dependencies and I don't really feel like the right person to decide. Other maintainers are welcome to comment!

Btw, thanks for splitting up the pull-request in smaller commits.
