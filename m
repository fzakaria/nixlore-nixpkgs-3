From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] stdenv, haskell: bonafied GHCJS cross compilation without stdenv.cc
Date: Wed, 25 Dec 2019 00:14:30 +0000
Message-ID: <74090.c568813150@nixpkgs.nixlore.dev>
In-Reply-To: <74090@nixpkgs.nixlore.dev>
References: <74090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74090#issuecomment-568813150
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added it, but it won't work yet (at least on 19.09) because ghcjs itself doesn't build. I think that's fine; I rather upstream whatever reflex-platform does to fix it after this change.
