From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Julia Pkgs in NixOS
Date: Thu, 15 Jun 2017 16:22:38 +0000
Message-ID: <20649.c308793395@nixpkgs.nixlore.dev>
In-Reply-To: <20649@nixpkgs.nixlore.dev>
References: <20649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20649#issuecomment-308793395
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using it, you just need to figure out the dependency of a package. I create a nix-shell env with Julia and the dependency the package needs, and set the Julia pkg dir to a subfolder of the project directory. I can upload an example tomorrow, not at my desk right now

Il 15 giugno 2017 18:19:26 CEST, AlexanderKoshkarov <notifications@github.com> ha scritto:
>I know it may be a wrong place to ask, but for this day, is there a way
>to at least install Julia packages  (IJulia.jl, Plots.jl, PyPlot.jl,
>DifferentialEquations.jl, Sundials.jl and so on)? It is the only thing
>which keeps me from trying NixOs one more time (last time all was good
>except I could not make Julia with packages work, it was a year ago)
>
>maybe you can comment here
>[https://www.reddit.com/r/NixOS/comments/6btseq/nixos_and_julia/](url)
>
>Sorry for the wrong place again, but I cannot find people who would
>share their experience with Julia under NixOs
>
>--
>You are receiving this because you authored the thread.
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/issues/20649#issuecomment-308792496

--
Inviato dal mio dispositivo Android con K-9 Mail. Perdonate la brevità.
