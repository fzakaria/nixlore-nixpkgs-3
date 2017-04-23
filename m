From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] Add Darwin as platform to various "broken" packages that actually build
Date: Sun, 23 Apr 2017 19:39:52 +0000
Message-ID: <25066.c296483211@nixpkgs.nixlore.dev>
In-Reply-To: <25066@nixpkgs.nixlore.dev>
References: <25066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25066#issuecomment-296483211
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I can get them. Interestingly, "miniupnpc" was already doing the same thing: https://github.com/ndowens/nixpkgs/blob/9d30abf7b201b6144883815fccf904e83555334b/pkgs/tools/networking/miniupnpc/default.nix#L21

I wonder if that was causing an error?
