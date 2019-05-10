From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreutils: fix musl cross compilation
Date: Fri, 10 May 2019 21:01:27 +0000
Message-ID: <61250.c491428919@nixpkgs.nixlore.dev>
In-Reply-To: <61250@nixpkgs.nixlore.dev>
References: <61250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61250#issuecomment-491428919
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Because you set `NIX_CFLAGS_COMPILE = [];` for all non-musl libc's.

That makes sense. I was hoping empty fields would be skipped when calculating the output hash, but I guess that would create problems...

I'll change it according to your suggestion.
