From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostscript: fix installed library name on darwin
Date: Thu, 16 Feb 2017 20:56:50 +0000
Message-ID: <22875.c280457765@nixpkgs.nixlore.dev>
In-Reply-To: <22875@nixpkgs.nixlore.dev>
References: <22875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22875#issuecomment-280457765
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I copied the approach used in `zlib`. It's also done in `postInstall` in various places in `llvm`. That said, it's done in `installPhase` in other packages, so there's no unanimous idiom.
