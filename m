From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Have git ask password in the terminal as the default option.
Date: Wed, 10 Feb 2021 11:08:23 +0000
Message-ID: <24311.c776632871@nixpkgs.nixlore.dev>
In-Reply-To: <24311@nixpkgs.nixlore.dev>
References: <24311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24311#issuecomment-776632871
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue with a freezing StumpWM here, I suspect the x11 askpass is incompatible somehow - this is a bug with StumpWM of course, but I would like to disable the graphical askpass all the same.

Workaround is to switch ttys and kill the askpass session in question (twice, it restarts), and then to use a key-based `ssh://` link instead of an `https://` one for git cloning. Luckily I don't need to actually ever do password authentication.
