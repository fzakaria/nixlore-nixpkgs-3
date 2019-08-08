From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notepadqq: use qt5's mkDerivation
Date: Thu, 08 Aug 2019 13:39:56 +0000
Message-ID: <66324.c519522424@nixpkgs.nixlore.dev>
In-Reply-To: <66324@nixpkgs.nixlore.dev>
References: <66324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66324#issuecomment-519522424
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is because the executable is a bash script and `wrapQtAppsHook` only wraps ELF headers.
> 
> You should use `wrapQtApp $out/bin/notepadqq` in `preFixup`.

Thanks, should have realized it was a bash script..
