From: "jamessan" <jamessan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim: Should statically link against jemalloc on OSX
Date: Fri, 07 Jul 2017 20:50:23 +0000
Message-ID: <27223.c313789718@nixpkgs.nixlore.dev>
In-Reply-To: <27223@nixpkgs.nixlore.dev>
References: <27223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27223#issuecomment-313789718
X-GitHub-Login: jamessan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As indicated in jemalloc/jemalloc#895 (comment), there is no issue (other than a program design failure in the case of neovim).

Your comment in that issue is quite vague.  What documentation are you referring to?  What behavior is expected?

I would be glad to look at fixing Neovim if it were clear that the problem was with Neovim.  There has been no response to the jemalloc issue that it isn't a jemalloc problem, so I don't see why you're so quick to say it isn't.
