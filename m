From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive: xelatex doesn't see fonts
Date: Wed, 02 May 2018 11:25:27 +0000
Message-ID: <24485.c385945841@nixpkgs.nixlore.dev>
In-Reply-To: <24485@nixpkgs.nixlore.dev>
References: <24485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24485#issuecomment-385945841
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The mentioned method only seems to work if mentioning a font by Name, not by filename


```
\setmathfont{latinmodern-math.otf}
```

does not work. 
whilst
```
\setmathfont{Latin Modern Math}
```
does work

 Many LaTex packages like (`unicode-math`) use this way of setting fonts, which is still broken
