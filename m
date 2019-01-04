From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dconf-0.30.1.drv fails to build with linker error on macOS
Date: Fri, 04 Jan 2019 17:24:18 +0000
Message-ID: <53307.c451509876@nixpkgs.nixlore.dev>
In-Reply-To: <53307@nixpkgs.nixlore.dev>
References: <53307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53307#issuecomment-451509876
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We probably should not build dconf on Darwin and use Mac-specific GSettings backend instead.
