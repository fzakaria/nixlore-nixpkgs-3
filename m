From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium dev 37.0.2054.3 crashes on print
Date: Thu, 04 Dec 2014 15:54:01 +0000
Message-ID: <3219.c65652815@nixpkgs.nixlore.dev>
In-Reply-To: <3219@nixpkgs.nixlore.dev>
References: <3219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3219#issuecomment-65652815
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat The strange thing is, `-I .` in `nixpkgs/` installs chrome 38 for me. When I use `-I nixpkgs=<realpath-to-.>` I get chromium 39 (or 40, for beta. Both are still crashing).
