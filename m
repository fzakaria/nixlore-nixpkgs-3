From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pdftk on Darwin
Date: Fri, 29 Sep 2017 07:17:12 +0000
Message-ID: <29715.c333050446@nixpkgs.nixlore.dev>
In-Reply-To: <29715@nixpkgs.nixlore.dev>
References: <29715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29715#issuecomment-333050446
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, I didn't realize this.  Patchelf is only for ELFs, so not for Darwin.  I'll just drop the phase on Darwin &ndash; I don't expect problems due to that, as it worked without it before.  @berdario: can you/someone test it on Darwin before I push it? https://github.com/NixOS/nixpkgs/commit/2bad0d83bee.patch
