From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: terminator terminal application breaks $PATH in nix
Date: Mon, 20 Sep 2021 17:51:04 +0000
Message-ID: <47290.c923145452@nixpkgs.nixlore.dev>
In-Reply-To: <47290@nixpkgs.nixlore.dev>
References: <47290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47290#issuecomment-923145452
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll just go ahead and un-stale this. It's still an issue and I ran into it.
The wrappers also set `PYTHONNOUSERSITE=true`, which could probably also cause some trouble.
