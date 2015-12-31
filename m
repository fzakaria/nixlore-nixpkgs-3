From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC: Harden(ed) NixOS
Date: Thu, 31 Dec 2015 07:23:38 +0000
Message-ID: <7220.c168139089@nixpkgs.nixlore.dev>
In-Reply-To: <7220@nixpkgs.nixlore.dev>
References: <7220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7220#issuecomment-168139089
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The naming will need improvements

Personally, I (also) prefer positively named variables with `false` as default in such cases.

> I wonder about using NIX_CFLAGS still, because thinking about it more, it might introduce warnings.

We also have `$NIX_CFLAGS_COMPILE`.
