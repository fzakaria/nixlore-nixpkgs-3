From: "hartwork" <hartwork@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtest: Add pkgconfig support
Date: Sat, 27 Oct 2018 20:59:56 +0000
Message-ID: <49310.c433654840@nixpkgs.nixlore.dev>
In-Reply-To: <49310@nixpkgs.nixlore.dev>
References: <49310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49310#issuecomment-433654840
X-GitHub-Login: hartwork
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder why `make install` is avoided here. It [works well](https://github.com/uriparser/uriparser/blob/master/.travis.yml#L29) with gtest 1.8.1 for me.
