From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texLive: xelatex should depend on lmodern fonts
Date: Wed, 23 Dec 2015 14:35:47 +0000
Message-ID: <4324.c166911596@nixpkgs.nixlore.dev>
In-Reply-To: <4324@nixpkgs.nixlore.dev>
References: <4324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4324#issuecomment-166911596
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I've forgotten about this issue.

With this;

```
  inherit (pkgs.texlive) scheme-basic xetex polyglossia euenc xunicode xetex-def;
```

The document builds fine, so `polyglossia` needs `euenc` but I'm unsure if `polyglossia` or `euenc` needs `xunicode`, same with `xunicode` for `xetex-def`.
