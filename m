From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPackages.clippy: init at rust-1.36.0
Date: Fri, 16 Aug 2019 05:24:20 +0000
Message-ID: <66681.c521888204@nixpkgs.nixlore.dev>
In-Reply-To: <66681@nixpkgs.nixlore.dev>
References: <66681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66681#issuecomment-521888204
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>>     Could we build rustfmt in the same way (i.e. from the rustc source tarball)?

> I suspect so.

I actually quite like the idea to build it from the rust tarball since clippy is closely linked to rustc and this way we can ensure it will be in sync.
