From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-plugins: Add --debug flag to update.py.
Date: Sat, 28 Mar 2020 14:42:27 +0000
Message-ID: <83008.c605456422@nixpkgs.nixlore.dev>
In-Reply-To: <83008@nixpkgs.nixlore.dev>
References: <83008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83008#issuecomment-605456422
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @teto You're right. I was under the impression that pdb wouldn't work but it does.
> 
> I'd be fine with eliminating `--debug`/`--sync` altogether and just having a `--proc` option taking an integer. Any objections? @Mic92 @rvolosatovs

Sounds good to me!
