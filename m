From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove NIX_CFLAGS_COMPILE where possible
Date: Mon, 02 Nov 2020 18:28:02 +0000
Message-ID: <79303.c720647170@nixpkgs.nixlore.dev>
In-Reply-To: <79303@nixpkgs.nixlore.dev>
References: <79303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79303#issuecomment-720647170
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not convinced getting rid of `NIX_CFLAGS_COMPILE` is a good idea. `NIX_CFLAGS_COMPILE` is consistent and reliable, unlike figuring out the magic incantation (often silently ignored) to tell the build system to pass a flag to the C compiler.
