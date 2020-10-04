From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia_13 doesn't build
Date: Sun, 04 Oct 2020 06:50:53 +0000
Message-ID: <82008.c703211981@nixpkgs.nixlore.dev>
In-Reply-To: <82008@nixpkgs.nixlore.dev>
References: <82008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82008#issuecomment-703211981
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Many of the failing tests are known upstream to be kind of suboptimally done but happen to run on the upstream testing infrastructure fine. I think we never got completely sure if it is all of the failing tests, though.

Oh interesting. Have we filed issues on the julia project for these failures? I'd be interested in working towards getting a working julia 1.5 derivation up.
