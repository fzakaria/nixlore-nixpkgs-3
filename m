From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maxx: init at 1.1.0
Date: Thu, 24 Aug 2017 06:43:25 +0000
Message-ID: <27096.c324548072@nixpkgs.nixlore.dev>
In-Reply-To: <27096@nixpkgs.nixlore.dev>
References: <27096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27096#issuecomment-324548072
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh, this looks pretty ugly. I think it would be better to redirecting reads to `/opt` to `$out/opt` using `libredirect`. Here is an example: https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/security/enpass/default.nix#L88
