From: "TikhonJelvis" <TikhonJelvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell packages that depend on JVM fail to build: "missing C library: jvm"
Date: Tue, 29 Nov 2016 01:10:16 +0000
Message-ID: <20669.c263446217@nixpkgs.nixlore.dev>
In-Reply-To: <20669@nixpkgs.nixlore.dev>
References: <20669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20669#issuecomment-263446217
X-GitHub-Login: TikhonJelvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like that fixed the problem on NixOS, but I'm still getting the same error on MacOS, even with the correct `--extra-lib` flag.
