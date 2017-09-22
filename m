From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: collision between texlive and asymptote
Date: Fri, 22 Sep 2017 19:24:15 +0000
Message-ID: <29671.c331538446@nixpkgs.nixlore.dev>
In-Reply-To: <29671@nixpkgs.nixlore.dev>
References: <29671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29671#issuecomment-331538446
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, never tried using the built-in asymptote code LaTeX package. I am 
not confident enough about the current TeXLive state: does it have 
a chance to find the asymptote package installed separately from its
combination machinery? If no, I guess removing the dot-sty in the 
asymptote installer is the only reasonable path.
