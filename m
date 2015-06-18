From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC is too big
Date: Thu, 18 Jun 2015 19:17:36 +0000
Message-ID: <8390.c113263533@nixpkgs.nixlore.dev>
In-Reply-To: <8390@nixpkgs.nixlore.dev>
References: <8390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8390#issuecomment-113263533
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra @peti what's the problem on depending on ghc with dyn libs? Isn't
that what we do for C/C++ apps that depend on libc/libstdc++ after all? Is
depending on ghc runtime libs so costly compared to statically linked libs?
Probably not.

On Thu, Jun 18, 2015 at 8:59 PM, Peter Simons notifications@github.com
wrote:

> @vcunat https://github.com/vcunat, splitting the different libs into
> multiple outputs is what #4504
> https://github.com/NixOS/nixpkgs/issues/4504 is about. I don't believe
> anyone is actively working on that issue, though.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/8390#issuecomment-113258161.

## 

NixOS Linux http://nixos.org
