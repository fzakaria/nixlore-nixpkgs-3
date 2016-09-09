From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: support on Darwin
Date: Fri, 09 Sep 2016 19:42:59 +0000
Message-ID: <8849.c246018501@nixpkgs.nixlore.dev>
In-Reply-To: <8849@nixpkgs.nixlore.dev>
References: <8849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8849#issuecomment-246018501
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we might best create "i686-darwin" (pseudo-)platform to support such use case(s). EDIT: maybe it's enough to take standard stdenv and `-m32` to `NIX_CFLAGS_COMPILE`.
