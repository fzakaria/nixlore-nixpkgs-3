From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lollypop: 1.0.5 -> 1.0.7, other stuff
Date: Wed, 24 Apr 2019 20:23:01 +0000
Message-ID: <60170.c486410879@nixpkgs.nixlore.dev>
In-Reply-To: <60170@nixpkgs.nixlore.dev>
References: <60170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60170#issuecomment-486410879
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd usually just use `lib` in python packages because you don't need `stdenv.mkDerivation`.
Elsewhere I correct people to use `stdenv.lib` but I share your confusion on that part.
