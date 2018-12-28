From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pandoc fails to build, citing missing dependency `tasty`
Date: Fri, 28 Dec 2018 00:46:35 +0000
Message-ID: <52995.c450263895@nixpkgs.nixlore.dev>
In-Reply-To: <52995@nixpkgs.nixlore.dev>
References: <52995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52995#issuecomment-450263895
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos-unstable` can advance even when the package set is pretty broken… (Related: #52929. AFAIK `nixpkgs-unstable` would not advance without `pandoc`.) `pandoc` has been fixed later, in 2534dddaa96af8faa442ba7ac360966c7990e773.
