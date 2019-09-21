From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos module for dunst
Date: Sat, 21 Sep 2019 21:35:13 +0000
Message-ID: <47398.c533831909@nixpkgs.nixlore.dev>
In-Reply-To: <47398@nixpkgs.nixlore.dev>
References: <47398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47398#issuecomment-533831909
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, but that has some drawbacks: like mainting all that options in track with upstream could be time consuming. The alternative is providing a `.settings` options that basically turns an arbitrary set of options into a configuration file (think .ini or some other simple format).
This is the proposal https://github.com/NixOS/rfcs/pull/42.
Also, since it's not linked here already: there is an open PR by @xaverdh, #58209
