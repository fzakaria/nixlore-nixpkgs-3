From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make llvmPackages_3_7 the default?
Date: Thu, 24 Sep 2015 20:27:12 +0000
Message-ID: <10046.c143041946@nixpkgs.nixlore.dev>
In-Reply-To: <10046@nixpkgs.nixlore.dev>
References: <10046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10046#issuecomment-143041946
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK we can't until mesa 11.x is used. cc @vcunat

On Thu, Sep 24, 2015, 13:25 Eric Seidel notifications@github.com wrote:

> Based on #9329 https://github.com/NixOS/nixpkgs/issues/9329 it seems
> that OSX 10.11 will need to use clang-3.7. Are there any objections
> (particularly from linux-land) to making llvmPackages_3_7 the default?
> 
> We could set the default for darwin only, but I'd rather not do that
> unless there's a good reason.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/10046.
