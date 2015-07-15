From: "johbo" <johbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix-prefetch-hg command does not work on darwin
Date: Wed, 15 Jul 2015 09:52:03 +0000
Message-ID: <8174.c121559615@nixpkgs.nixlore.dev>
In-Reply-To: <8174@nixpkgs.nixlore.dev>
References: <8174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8174#issuecomment-121559615
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess this will be fixed by cd52c044568bdf1108428698048a9af92dc0b625 and ffd0539eba473348f752fa8ab1f1f55388634f8f

They seem to change from a hardcoded `/etc/ssl/...` to something based on `cacerts` in the nix-store.
