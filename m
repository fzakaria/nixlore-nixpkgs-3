From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scarab: Add version test
Date: Sat, 08 Mar 2025 15:39:53 +0000
Message-ID: <345209.c2708359626@nixpkgs.nixlore.dev>
In-Reply-To: <345209@nixpkgs.nixlore.dev>
References: <345209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345209#issuecomment-2708359626
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250308153953.SpcDjlF78I9ln-avA4ExxHS_9sLHGZoloI70Jvx1s7U@z>

> > Unhandled exception. System.UnauthorizedAccessException: Access to the path '/homeless-shelter' is denied.
> 
> This means HOME needs to be set in testVersion. Or you just use `pkgs.runCommand` directly.

Thanks for the info; this sort of thing is not obvious ! I've asked upstream if they can patch to allow the program to print the version number without attempting to use a graphical environment.
