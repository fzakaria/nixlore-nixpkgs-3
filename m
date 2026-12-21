From: "ember5222" <ember5222@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taskopen: 2.0.3 -> 2.0.3-unstable-2026-05-21
Date: Mon, 21 Dec 2026 13:59:18 +0000
Message-ID: <604436.c7914438202@nixpkgs.nixlore.dev>
In-Reply-To: <604436@nixpkgs.nixlore.dev>
References: <604436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604436#issuecomment-7914438202
X-GitHub-Login: ember5222
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested the build on my linux machine and it built successfully. it's also great that you included fix for scripts in build, if i remember correctly scripts didn't work previously with Makefile build.

I'm still new to nix and nixpkgs, so just to confirm my understanding:  we used nim_lk  and manually replicated steps from source's makefile because nix build use network isolation build and makefile build used nimble setup which requires network access and doesn't work (that what i encountered when i try to with makefile with `nix-build -A taskopen` command).
