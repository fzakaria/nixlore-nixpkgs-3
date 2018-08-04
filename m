From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive: xelatex doesn't see fonts
Date: Sat, 04 Aug 2018 22:25:51 +0000
Message-ID: <24485.c410481675@nixpkgs.nixlore.dev>
In-Reply-To: <24485@nixpkgs.nixlore.dev>
References: <24485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24485#issuecomment-410481675
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried opening it with a different PDF viewer (evince) and the fonts are displayed correctly so it must be something with zathura. I noticed when I scroll the PDF zathura floods the console with
```
warning: cannot draw text since font and size not set
error: name too long
```
I'll look into and maybe report it if it's not known already. Sorry for the noise.
