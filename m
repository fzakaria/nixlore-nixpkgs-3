From: "dguibert" <dguibert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darcs: compile with ghc 8.8
Date: Fri, 17 Apr 2020 19:33:15 +0000
Message-ID: <84573.c615427429@nixpkgs.nixlore.dev>
In-Reply-To: <84573@nixpkgs.nixlore.dev>
References: <84573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84573#issuecomment-615427429
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This is pretty hard to understand what is going on. Is there any way to get a patch for this instead of using `sed`?
> 
> I've run the commands and produced this:
> 
> [darcs-Compile-against-GHC-8.8.patch.txt](https://github.com/NixOS/nixpkgs/files/4494717/darcs-Compile-against-GHC-8.8.patch.txt)

Thanks. I took your patch and remove the changes in comments ;-)
I've also rebase this PR to haskell-updates.
