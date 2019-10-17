From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Wine series3
Date: Thu, 17 Oct 2019 18:27:55 +0000
Message-ID: <71216.c543303123@nixpkgs.nixlore.dev>
In-Reply-To: <71216@nixpkgs.nixlore.dev>
References: <71216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71216#issuecomment-543303123
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we `sources.nix` was exposed in a way that could be overridden with an option that situation would look different.

`wine.overrideDerivation` should already allow source overrides. Still, for a pinned wine3, a c&p'd derivation is ok, to guard against config changes.

> I'll try to run the builds with `stable` again and see if I can get the error message; but this will take quite a few hours of recompiling packages.

Yeah, wine is quite heavy. I don't have a beefy mac (or any for that matter), unfortunately. Maybe somebody in IRC does?

> here's the error that wine keeps reporting with wine4 on macOS:

~Is there an upstream ticket for that?~ EDIT I see, you answered that ..
