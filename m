From: "har7an" <har7an@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] docs: Mention more shell functions in `stdenv`
Date: Thu, 05 Nov 2026 13:00:54 +0000
Message-ID: <543787.c6658635300@nixpkgs.nixlore.dev>
In-Reply-To: <543787@nixpkgs.nixlore.dev>
References: <543787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543787#issuecomment-6658635300
X-GitHub-Login: har7an
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261105130054.nRSaF_oxfx_cbKVZ_zddPdp7UyyY6y82PJUXPikx9cA@z>

I added a large bunch of extra shell functions and took your review comments to heart (I hope). I thought I had all functions until I realized there's 2/3rd of the file missing. I'm currently working on those, but I discovered that some of them are used only internally in `nixpkgs` like `addEnvHooks`, `findInputs`, `activatePackage`, which seem to relate to cross compiling I guess...?

Anyway, I'm currently working on the rest. Let me know what you think so far, we can also split this up and take the PR as it is right now while I prepare the rest in a separate contribution. I'll happily squash the commits once you're fine with the result, but for the sake of reviewing I'll just stack them on top of each other until we're there.
