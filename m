From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] socat: fix darwin build
Date: Fri, 26 Apr 2019 15:04:55 +0000
Message-ID: <60257.c487090399@nixpkgs.nixlore.dev>
In-Reply-To: <60257@nixpkgs.nixlore.dev>
References: <60257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60257#issuecomment-487090399
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a patch that's likely correct on all platforms, but only necessary on Darwin. I've set it to be Darwin-only, but don't know the idiom here.
