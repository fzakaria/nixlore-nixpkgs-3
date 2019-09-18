From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ammonite "exec" format issue on fish
Date: Wed, 18 Sep 2019 01:18:40 +0000
Message-ID: <68151.c532477223@nixpkgs.nixlore.dev>
In-Reply-To: <68151@nixpkgs.nixlore.dev>
References: <68151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68151#issuecomment-532477223
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not really sure, I think it has mostly to do with the nix package rather than upstream.

Maybe add a shebang for /bin/sh or require bash and add a bash shebang or have a fish version (an `amm.fish`)?
