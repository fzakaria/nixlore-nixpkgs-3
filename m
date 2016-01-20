From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: fix on darwin
Date: Wed, 20 Jan 2016 15:16:27 +0000
Message-ID: <11798.c173234634@nixpkgs.nixlore.dev>
In-Reply-To: <11798@nixpkgs.nixlore.dev>
References: <11798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11798#issuecomment-173234634
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I tried to avoid the dance, but couldn't make that work, either. It's been a long, boring voyage :)

I did a new build last night, so I'll work it over today to make sure everything is ship shape on Darwin. It seems fine from poking around clang and GHC, but I'll update if I find a problem.
