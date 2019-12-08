From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rails: init at 6.0.1
Date: Sun, 08 Dec 2019 03:15:13 +0000
Message-ID: <74925.c562908487@nixpkgs.nixlore.dev>
In-Reply-To: <74925@nixpkgs.nixlore.dev>
References: <74925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74925#issuecomment-562908487
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>In the first place, why are there two different ways of packaging ruby packages?

@waiting-for-dev the ruby section document explain the differences https://github.com/NixOS/nixpkgs/blob/e16df73d3040526fdf5f6a34adae79dedb0387ba/doc/languages-frameworks/ruby.section.md. In this case you need to update the default gemset, in order to update rails.

For rails development, I recommend to use `bundlerEnv` with `nix-shell`
