From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv: principial linking problems when putting static and dynamic libraries into different directories
Date: Sun, 21 Aug 2016 18:16:26 +0000
Message-ID: <12085.c241272629@nixpkgs.nixlore.dev>
In-Reply-To: <12085@nixpkgs.nixlore.dev>
References: <12085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12085#issuecomment-241272629
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2 random ideas i had
- symlink the .so from ${static}/lib/ so you can put just the static output in -L and get both
- buildEnv all of the inputs into a single path?
