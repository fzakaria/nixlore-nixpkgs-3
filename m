From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texLiveLatexXColor (and thus texLiveBeamer and texLiveFull) fail to build
Date: Mon, 24 Aug 2015 21:28:22 +0000
Message-ID: <9318.c134385595@nixpkgs.nixlore.dev>
In-Reply-To: <9318@nixpkgs.nixlore.dev>
References: <9318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9318#issuecomment-134385595
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, my bad, the binary is called `biber`, `biblatex` is a TeX package
which normally has it (in most distros). It's always bugged me that
NixOS had `biblatex` without `biber`, yet I was scared to touch texLive
since its rebuilds took forever.
