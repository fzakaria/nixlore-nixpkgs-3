From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cross compilation: xxx-config binaries
Date: Thu, 29 Nov 2018 20:25:01 +0000
Message-ID: <51176.c442980595@nixpkgs.nixlore.dev>
In-Reply-To: <51176@nixpkgs.nixlore.dev>
References: <51176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51176#issuecomment-442980595
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we can post-build patch as @Mic92 or patch the original on a case-by-case basis. The pcre-case where they correctly build using `CC_FOR_BUILD` or whatever is a good model we can point to upstream, but we should probably let them know they should just go straight to using package config too.

In any case, I think upstreaming and upstream dev awareness is a big part of this, as downstream solutions are much worse in this case. I've been trying to push against upstream with the related case of compilers and standard libraries being built together; progress slow but I believe feasible.
