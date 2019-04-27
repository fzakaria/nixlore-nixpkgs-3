From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pazi: init
Date: Sat, 27 Apr 2019 17:32:25 +0000
Message-ID: <60324.c487305191@nixpkgs.nixlore.dev>
In-Reply-To: <60324@nixpkgs.nixlore.dev>
References: <60324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60324#issuecomment-487305191
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> some package paths are already looked for by the shell ($out/share/zsh/site-functions/ for zsh for instance)

I'm a bit confused about zsh. Is site-functions only for completion? Are aliases considered completion too? I think I saw that files related to completion should be named with an underscore prefix.

Not sure if I need `#compdef pazi` and `#autoload`.
