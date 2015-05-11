From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rxvt_unicode should have a dependency on rxvt_unicode.terminfo
Date: Mon, 11 May 2015 14:58:17 +0000
Message-ID: <7787.c100936161@nixpkgs.nixlore.dev>
In-Reply-To: <7787@nixpkgs.nixlore.dev>
References: <7787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7787#issuecomment-100936161
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree.
Probably it's enough to just symlink the terminfo output into `rxvt_unicode`'s output itself.
Or perhaps there's a nicer way to have the terminfo propagate into environments?
