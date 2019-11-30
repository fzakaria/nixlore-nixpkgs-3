From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: rocket.chat
Date: Sat, 30 Nov 2019 04:17:06 +0000
Message-ID: <74686.c559910949@nixpkgs.nixlore.dev>
In-Reply-To: <74686@nixpkgs.nixlore.dev>
References: <74686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74686#issuecomment-559910949
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was looking into packaging the [server component](https://github.com/RocketChat/Rocket.Chat). After [fixing their `package-lock.json`](https://github.com/RocketChat/Rocket.Chat/issues/15408) I was able to use [node2nix](https://github.com/svanderburg/node2nix) to generate nix expressions for it. However it can't build successfully due to some error I couldn't be bothered to look into. And node2nix doesn't seem to be very override-friendly iirc.
