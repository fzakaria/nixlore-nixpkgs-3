From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: idris package missing gmp.h, can't compile hello world.
Date: Sat, 09 Feb 2019 00:16:48 +0000
Message-ID: <54579.c461990264@nixpkgs.nixlore.dev>
In-Reply-To: <54579@nixpkgs.nixlore.dev>
References: <54579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54579#issuecomment-461990264
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ar1a You are meant to use `idrisPackages.with-packages` to install additional packages with the compiler. I don't understand why the `idris` attribute it broken though from a brief look.
