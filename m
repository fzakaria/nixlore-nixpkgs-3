From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gcc-wrapper: Correctly handle response files.
Date: Tue, 19 Aug 2014 07:26:12 +0000
Message-ID: <3654.c52598926@nixpkgs.nixlore.dev>
In-Reply-To: <3654@nixpkgs.nixlore.dev>
References: <3654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3654#issuecomment-52598926
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, some builds still are doing this even when below that. But anyway, I'm already working on patching binutils and gcc directly, to get rid of the wrapper entirely. That way we handle all this after the expansion of the arguments is done and no longer need to do these workarounds.
