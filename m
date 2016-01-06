From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No documentation for listings latex package
Date: Wed, 06 Jan 2016 12:36:39 +0000
Message-ID: <12174.c169314845@nixpkgs.nixlore.dev>
In-Reply-To: <12174@nixpkgs.nixlore.dev>
References: <12174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12174#issuecomment-169314845
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I already read it (several times :-)) and I thought it was inaccurate because `texdoc koma-script` worked and I didn't know `koma-script` was more _core_ than `listings`. I also already tried the following and variants without success:

``` nix
{
texlive = texlive.combine {
  inherit (texlive) scheme-full;
  pkgFilter = pkg: true;
};
}
```
