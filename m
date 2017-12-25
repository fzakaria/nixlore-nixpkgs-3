From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use prebuilt GHC to compile hscolor
Date: Mon, 25 Dec 2017 14:16:34 +0000
Message-ID: <32609.c353872178@nixpkgs.nixlore.dev>
In-Reply-To: <32609@nixpkgs.nixlore.dev>
References: <32609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32609#issuecomment-353872178
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've given this a try, but because of `alex` and `happy` it's best to use `bootPkgs` and pass the package set a binary ghc to get only executables. So this work depends on https://github.com/NixOS/nixpkgs/pull/29688
