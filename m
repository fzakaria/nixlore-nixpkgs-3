From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backport Steam fix to 17.09
Date: Fri, 15 Dec 2017 20:47:54 +0000
Message-ID: <32721.c352108108@nixpkgs.nixlore.dev>
In-Reply-To: <32721@nixpkgs.nixlore.dev>
References: <32721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32721#issuecomment-352108108
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that there is no `steam-runtime-wrapped(-i686)` (only `steam-runtime(-i686)`) in scope so as is this seems to trigger an eval error..
