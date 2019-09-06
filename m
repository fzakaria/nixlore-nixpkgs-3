From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gildas: 20190701_a -> 20190901_a
Date: Fri, 06 Sep 2019 08:56:02 +0000
Message-ID: <65726.c528772707@nixpkgs.nixlore.dev>
In-Reply-To: <65726@nixpkgs.nixlore.dev>
References: <65726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65726#issuecomment-528772707
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tested the build on:
> 
> * NixOS with sandboxing
> * Nix under Debian
>   Both build successfully...

Yes, it looks like an issue with `gfortran` on OfBorg. I suppose we can just ignore it, since the package builds fine on all platforms.
