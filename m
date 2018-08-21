From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {cc,bintools}-wrapper, ghc, libgcc: Define wrapper env vars as full paths
Date: Tue, 21 Aug 2018 14:21:56 +0000
Message-ID: <44767.c414691672@nixpkgs.nixlore.dev>
In-Reply-To: <44767@nixpkgs.nixlore.dev>
References: <44767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44767#issuecomment-414691672
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, this is in master now, but we would better fixup at least the most common closure offenders, e.g. python.  EDIT: or
> We might consider using absolute paths only when cross-compiling, or something like that. (I guess that's the case where confusion happens most easily and it's better to use absolute paths then.)
