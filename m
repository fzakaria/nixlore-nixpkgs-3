From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make mpv mpris plugin install script not as $out
Date: Mon, 22 Jul 2019 07:25:02 +0000
Message-ID: <64976.c513673152@nixpkgs.nixlore.dev>
In-Reply-To: <64976@nixpkgs.nixlore.dev>
References: <64976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64976#issuecomment-513673152
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for referencing that. I've had some troubles replacing all of my package overrides with overlays. I've hit the same error [as here](https://stackoverflow.com/questions/54050793/error-value-is-a-function-while-a-list-was-expected-at-stage-nix1898) but I couldn't figure out what's the solution from reading the comments. Also, following exactly what the official documentation suggested, I got other syntax / list vs set etc errors. Anyway, I can't really contribute a PR for the 'Package Notes' chapter in the manual.. Sorry.
