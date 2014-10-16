From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "cabal: enable multi-threaded builds with GHC 7.8.x or later"
Date: Thu, 16 Oct 2014 18:22:56 +0000
Message-ID: <4554.c59406528@nixpkgs.nixlore.dev>
In-Reply-To: <4554@nixpkgs.nixlore.dev>
References: <4554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4554#issuecomment-59406528
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a shame to leave those cores unused, but I guess it's the right thing to do at this point. Mixing builds from different sources has become nigh impossible since this feature was enabled.
