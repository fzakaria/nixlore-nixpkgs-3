From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rock64 SD image support
Date: Mon, 19 Feb 2018 05:35:35 +0000
Message-ID: <35166.c366593139@nixpkgs.nixlore.dev>
In-Reply-To: <35166@nixpkgs.nixlore.dev>
References: <35166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35166#issuecomment-366593139
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That *wasn't* sufficient.

However, I realize I can ensure `hostPlatform.platform.kernelAutoModules = false;` to prevent automatically compiling a bunch of optional modules, which brings the diff down quite a bit between the 
Nix generated config vs the one from ayufan's `linux-build`.

Trying to build that now, and crossing my fingers.
