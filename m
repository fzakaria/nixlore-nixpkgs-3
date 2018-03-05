From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: latex: can't find cleveref.sty even though kpsewhich finds it
Date: Mon, 05 Mar 2018 07:15:29 +0000
Message-ID: <36325.c370329600@nixpkgs.nixlore.dev>
In-Reply-To: <36325@nixpkgs.nixlore.dev>
References: <36325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36325#issuecomment-370329600
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had a similar problem with another package. I think vimtex or latex maintains some kind of cache, so it was running with a latexmk from an old generation. Once I do :VimtexClean, it seems to work as expected. Sorry for the trouble.
