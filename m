From: "TikhonJelvis" <TikhonJelvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell sparkle package fails to build with Gradle error
Date: Wed, 30 Nov 2016 03:09:32 +0000
Message-ID: <20802.c263770755@nixpkgs.nixlore.dev>
In-Reply-To: <20802@nixpkgs.nixlore.dev>
References: <20802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20802#issuecomment-263770755
X-GitHub-Login: TikhonJelvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome. That fixed the immediate Gradle problem, but now Gradle can't find the JVM dependencies it needs (ie `spark-core`).

I tried adding `spark` to `libraryToolDepends`, but it didn't fix the problem.
