From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC: Optional dependency on llvm?
Date: Fri, 04 Apr 2014 07:25:49 +0000
Message-ID: <312.c39538309@nixpkgs.nixlore.dev>
In-Reply-To: <312@nixpkgs.nixlore.dev>
References: <312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312#issuecomment-39538309
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's just not very pure to do it the way it's done now (just have both ghc
and llvm in PATH), but it doesn't seem like many people want to urgently
change this right now.

2014-04-04 3:09 GMT+02:00 Shea Levy notifications@github.com:

> Are we planning to wrap ghc with llvm for users that want that? If not, is
> there any action left to take on this?
> 
> ## 
> 
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/issues/312#issuecomment-39523052
> .
