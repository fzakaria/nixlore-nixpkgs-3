From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixes go 1.1.2 compilation on OSX Maverick
Date: Sun, 17 Nov 2013 20:19:55 +0000
Message-ID: <1231.c28662769@nixpkgs.nixlore.dev>
In-Reply-To: <1231@nixpkgs.nixlore.dev>
References: <1231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1231#issuecomment-28662769
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sun, Nov 17, 2013 at 05:35:57AM -0800, Jonas Pfenniger wrote:

> Apparently Apple thinks that faking gcc wiht a clang stub but not providing a
> compatile libgcc.a is not going to cause any issues. They really do hate GPL.

So it is a broad apple issue? Isn't this patch harming any users then? Other
versions of the OS, ...
