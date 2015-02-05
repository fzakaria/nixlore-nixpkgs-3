From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kill libiconvOr*
Date: Thu, 05 Feb 2015 16:59:50 +0000
Message-ID: <6166.c73083030@nixpkgs.nixlore.dev>
In-Reply-To: <6166@nixpkgs.nixlore.dev>
References: <6166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6166#issuecomment-73083030
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would expect that in most cases the needed flags are detected and used automatically, but I know little about darwin stuff (never had one). In other cases, it can be e.g. `lib.optionalString stdenv.isDarwin "-liconv"`. I doubt anyone tested it elsewhere anyway...
