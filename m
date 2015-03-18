From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mplayer: add (optionally) jack to NIX_LDFLAGS
Date: Wed, 18 Mar 2015 10:15:37 +0000
Message-ID: <6863.c82874175@nixpkgs.nixlore.dev>
In-Reply-To: <6863@nixpkgs.nixlore.dev>
References: <6863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6863#issuecomment-82874175
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jack2 provides a pkgconfig file and there's -ljack already there. Can you please paste the error you get when building with jackaudioSupport?
