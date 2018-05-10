From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Julia Pkgs in NixOS
Date: Thu, 10 May 2018 07:36:18 +0000
Message-ID: <20649.c387977149@nixpkgs.nixlore.dev>
In-Reply-To: <20649@nixpkgs.nixlore.dev>
References: <20649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20649#issuecomment-387977149
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for future reference, it might be interesting to look at https://github.com/JuliaLang/PackageCompiler.jl and do something like what it does in nixos. I tried it and (for packages it is working with) is incredibly fast. If we precompile everything in the derivation, with slower nixos-rebuild / nix-env loading we have a super fast julia loading time. If anybody has experience with julia precompilation and can comment about it, it would be great to have an idea on the feasibility of the thing
