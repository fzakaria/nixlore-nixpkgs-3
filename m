From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add microscheme
Date: Sun, 15 Feb 2015 21:07:58 +0000
Message-ID: <6342.c74437077@nixpkgs.nixlore.dev>
In-Reply-To: <6342@nixpkgs.nixlore.dev>
References: <6342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6342#issuecomment-74437077
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did look other derivations as suggested... At least the first [2 pages of results](https://github.com/NixOS/nixpkgs/search?p=2&q=wrapProgram&utf8=%E2%9C%93)... 

I do not say it's for all of them but what I saw is that the ones using `postInstall` do not define other phases. And others wrap their programs directly in the `installPhase`. 
So I give it a try and it worked.
