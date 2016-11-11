From: "fmthoma" <fmthoma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: i3 4.13 update
Date: Fri, 11 Nov 2016 16:09:17 +0000
Message-ID: <20296.c259991153@nixpkgs.nixlore.dev>
In-Reply-To: <20296@nixpkgs.nixlore.dev>
References: <20296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20296#issuecomment-259991153
X-GitHub-Login: fmthoma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, and indeed the `./configure` and `Makefile` are already included with the source distribution for `i3`, but I had to add the `autoreconfHook` for `i3-gaps`.
