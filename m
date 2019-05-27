From: "dguibert" <dguibert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to override glibc with a patch for a specific package?
Date: Mon, 27 May 2019 16:46:11 +0000
Message-ID: <50329.c496264275@nixpkgs.nixlore.dev>
In-Reply-To: <50329@nixpkgs.nixlore.dev>
References: <50329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50329#issuecomment-496264275
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 Have you a working stdenv with your patched glibc?
I also need a custom glibc version for a package, tried the example from @matthewbauer as well but don't figure out how to get an overriden stdenv. Any of my attemps to get it via an overlay lead to the inifinite recursion...
