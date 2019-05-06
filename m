From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox-bin: 66.0.3 -> 66.0.4, firefox-esr: 60.6.1esr -> 60.6.2esr
Date: Mon, 06 May 2019 08:39:52 +0000
Message-ID: <61034.c489548390@nixpkgs.nixlore.dev>
In-Reply-To: <61034@nixpkgs.nixlore.dev>
References: <61034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61034#issuecomment-489548390
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't find the actual error message in the log. Did you maybe run out of `/tmp` space?

@taku0 fyi: `nix-build` defaults to building from the current directory, so `-I` isn't necessary.
