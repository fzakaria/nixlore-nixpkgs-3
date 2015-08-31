From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: find -perm /mode doesn't work on Darwin
Date: Mon, 31 Aug 2015 10:18:57 +0000
Message-ID: <9044.c136324230@nixpkgs.nixlore.dev>
In-Reply-To: <9044@nixpkgs.nixlore.dev>
References: <9044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9044#issuecomment-136324230
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What version of findutils is cygwin using ? Nix is packaging the latest GNU
release which still supports the deprecated format.

On Mon, 31 Aug 2015 10:36 Eelco Dolstra notifications@github.com wrote:

> Breaking Darwin would be a major regression, so it might be best to revert
> this, unless somebody has a quick fix.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/9044#issuecomment-136315835.
