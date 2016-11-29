From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell packages that depend on JVM fail to build: "missing C library: jvm"
Date: Tue, 29 Nov 2016 09:34:05 +0000
Message-ID: <20669.c263520981@nixpkgs.nixlore.dev>
In-Reply-To: <20669@nixpkgs.nixlore.dev>
References: <20669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20669#issuecomment-263520981
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have a MacOS system, so I can't really investigate, but I suspect it's related to the library version. Can you try  `${pkgs.openjdk}/lib/openjdk/jre/lib/server` instead of `${pkgs.openjdk}/lib/openjdk/jre/lib/amd64/server` ?
