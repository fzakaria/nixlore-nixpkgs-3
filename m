From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nerdfonts not installing
Date: Wed, 10 Oct 2018 18:10:55 +0000
Message-ID: <47921.c428674613@nixpkgs.nixlore.dev>
In-Reply-To: <47921@nixpkgs.nixlore.dev>
References: <47921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47921#issuecomment-428674613
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

relevant section is 
```
with pkgs;
fonts.fonts = [ nerdfonts powerline-fonts ];
```

every other font installs and is usuable just fine this way except for nerdfonts.
