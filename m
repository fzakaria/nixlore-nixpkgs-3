From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fglrx: fix fglrx_dri.so
Date: Mon, 04 Jan 2016 14:51:13 +0000
Message-ID: <11817.c168696734@nixpkgs.nixlore.dev>
In-Reply-To: <11817@nixpkgs.nixlore.dev>
References: <11817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11817#issuecomment-168696734
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> An app segfaulting is not the expected behavior, even if it's not the tool you think should be used.

I agree with that, but IIRC it was always so with AMD/ATI proprietary drivers. I suspect it's an upstream issue, and honestly... glxinfo is built from repository called "mesa-demos" ;-)
