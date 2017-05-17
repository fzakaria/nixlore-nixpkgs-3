From: "shosti" <shosti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtk+ 2 doesn't recognize default themes
Date: Wed, 17 May 2017 21:05:02 +0000
Message-ID: <25838.c302231377@nixpkgs.nixlore.dev>
In-Reply-To: <25838@nixpkgs.nixlore.dev>
References: <25838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25838#issuecomment-302231377
X-GitHub-Login: shosti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, actually that seems to have done the trick. Incidentally, I'd tried that
earlier with gtk2-x11 but it didn't work—what is the difference between the two
packages?

I still feel like it might make sense to either document the behavior better or
to auto-link when it isn't explicitly included in `systemPackages` though.
