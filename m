From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lutris fails to find Vulkan or OpenGL libraries
Date: Wed, 18 Sep 2019 18:59:06 +0000
Message-ID: <69037.c532820951@nixpkgs.nixlore.dev>
In-Reply-To: <69037@nixpkgs.nixlore.dev>
References: <69037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69037#issuecomment-532820951
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

However, when running `ls /nix/store/*glibc*/etc`, none of them have `ld.so.cache`, so this makes me wonder if that's not supposed to be in the nix store.
Couldn't find anything relevant in `/run/current-system` either.
