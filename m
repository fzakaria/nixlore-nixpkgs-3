From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: regressions due to patchelf: 0.9 -> 0.10
Date: Wed, 03 Jun 2020 14:08:46 +0000
Message-ID: <69213.c638222482@nixpkgs.nixlore.dev>
In-Reply-To: <69213@nixpkgs.nixlore.dev>
References: <69213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69213#issuecomment-638222482
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I've merged a bunch of patchelf patches including the possible fix, could you setup staging using `patchelfUnstable` from recent master?
