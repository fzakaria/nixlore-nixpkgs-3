From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Since installing texlive.combined.scheme-full, system updates cause recompilations
Date: Sun, 21 Jun 2020 18:05:44 +0000
Message-ID: <88045.c647161508@nixpkgs.nixlore.dev>
In-Reply-To: <88045@nixpkgs.nixlore.dev>
References: <88045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88045#issuecomment-647161508
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not fixed. ~~I think, the problem might be that we are missing `texlive.bin.core-big.meta.platforms`.~~ **edit:** nevermind, there was an unrelated regression for `texlive.bin.core-big`
