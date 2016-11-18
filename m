From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs24Macport (emacs-24.5-mac-5.15) is missing autoconf and automake on OS X
Date: Fri, 18 Nov 2016 13:47:01 +0000
Message-ID: <20488.c261535154@nixpkgs.nixlore.dev>
In-Reply-To: <20488@nixpkgs.nixlore.dev>
References: <20488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20488#issuecomment-261535154
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general, I'm in favor of killing old versions of things that aren't needed by anything else. I don't use emacs though so I don't know whether that's appropriate in this case.

> On Nov 18, 2016, at 06:56, Periklis Tsirakidis notifications@github.com wrote:
> 
> @TikhonJelvis good catch, since i put the emacs25macport, i dismissed to check for its predecessor. It's an easy fix, add autoconf and automake to parameter list and in buildInputs. I am currently out of office. If not fixed till Monday, i'll push a PR then.
> 
> Off-Topic: @copumpkin & @jwiegley Should we retire this package? What's your opinion?
> 
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub, or mute the thread.
