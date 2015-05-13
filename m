From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin can't unpack nghttp2-0.7.13.tar.xz because there's no xz in stdenv
Date: Wed, 13 May 2015 18:40:08 +0000
Message-ID: <7825.c101771592@nixpkgs.nixlore.dev>
In-Reply-To: <7825@nixpkgs.nixlore.dev>
References: <7825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7825#issuecomment-101771592
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed in 6516cc48c7082700905d23ab32b28a872fdbfa58

On Wed, May 13, 2015 at 10:08 AM Vladimír Čunát notifications@github.com
wrote:

> Oh, we do that in quite a few expressions for packages involved during
> bootstrap. So *.bz2 source, I guess, as we probably want http2 in fetchurl.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/7825#issuecomment-101748732.
