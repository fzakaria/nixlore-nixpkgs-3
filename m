From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Baloo file indexer runs at 100% CPU
Date: Wed, 06 May 2020 23:29:49 +0000
Message-ID: <81131.c624943678@nixpkgs.nixlore.dev>
In-Reply-To: <81131@nixpkgs.nixlore.dev>
References: <81131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81131#issuecomment-624943678
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's possible it's trying to index the /nix or /tmp directories. 

Or maybe your /home is that big :3 Baloo's also a huge memory hog, I usually disable it right away...
