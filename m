From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Pleasant Ruby support
Date: Fri, 24 Oct 2014 17:22:12 +0000
Message-ID: <3491.c60420295@nixpkgs.nixlore.dev>
In-Reply-To: <3491@nixpkgs.nixlore.dev>
References: <3491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3491#issuecomment-60420295
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aflatter Can you give me a few examples of gems where the platform needs to be taken into account? My understanding is that, at least in theory, the basic `"ruby"` platform should suffice, assuming that any extensions contained therein can compile on the host machine. I _think_ the platform is mostly used as a way of packaging up pre-built binaries for different OSes (which isn't a problem in our case, since Nix should be able to deterministically build any given package)
