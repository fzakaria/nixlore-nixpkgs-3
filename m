From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libressl: add 3.1.3, default to it, remove 2.9
Date: Tue, 26 May 2020 17:28:53 +0000
Message-ID: <88195.c634166371@nixpkgs.nixlore.dev>
In-Reply-To: <88195@nixpkgs.nixlore.dev>
References: <88195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88195#issuecomment-634166371
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> An even cleaner solution, would be this

Yes, that seems like the cleanest solution to me too. I added that, and I squashed 082e12f. Please take another look.

I can also confirm that `wasm-pack` is no longer affected, because when I tried to build it, I got it from cache.nixos.org.
