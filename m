From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mxnet: 1.1.0 -> 1.2.0
Date: Sat, 11 Aug 2018 22:26:17 +0000
Message-ID: <42807.c412305332@nixpkgs.nixlore.dev>
In-Reply-To: <42807@nixpkgs.nixlore.dev>
References: <42807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42807#issuecomment-412305332
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `openblas` is generally preferred to `liblapack` and `atlas`. At least the `atlas` build on nix takes ages (IIRC it is optimized and not possible to disable it) and I think there are some aarch issues.

So you might try to just replace it with `openblas`.
