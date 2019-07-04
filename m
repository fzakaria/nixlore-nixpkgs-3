From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromiumDev: doesn't build (part 2)
Date: Thu, 04 Jul 2019 19:43:15 +0000
Message-ID: <63836.c508564379@nixpkgs.nixlore.dev>
In-Reply-To: <63836@nixpkgs.nixlore.dev>
References: <63836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63836#issuecomment-508564379
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I got it to build its own zlib and got past that error at least? Doesn't really seem ideal:

https://github.com/colemickens/nixpkgs/tree/chromium-perfetto (My cmpkgs branch might also be interesting, it's just some chromium stuff right now that I'm building and pushing to colemickens.cachix.org).
