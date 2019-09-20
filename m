From: "gyroninja" <gyroninja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emoji Fonts Crash st
Date: Fri, 20 Sep 2019 04:58:17 +0000
Message-ID: <69073.c533405828@nixpkgs.nixlore.dev>
In-Reply-To: <69073@nixpkgs.nixlore.dev>
References: <69073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69073#issuecomment-533405828
X-GitHub-Login: gyroninja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>because one application crashes trying to load them.

Perhaps, this issue was filed poorly. It is an issue with xorg.libXft which several packages in NixOS use. Since enableDefaultFonts is by default off I guess it is my fault that it's pulling it in, but it is still annoying that this change cause a regression for me even though I changed nothing on my end in my config.
