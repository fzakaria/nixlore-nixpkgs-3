From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Julia 1.0.1 PyPlot module compile fails: UndefVarError: v not defined
Date: Sat, 17 Nov 2018 12:53:01 +0000
Message-ID: <50415.c439614474@nixpkgs.nixlore.dev>
In-Reply-To: <50415@nixpkgs.nixlore.dev>
References: <50415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50415#issuecomment-439614474
X-GitHub-Login: fusion809
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I'll be ....ed, your approach does seem to build right. It's merely my approach of installing Julia with `nix-env -i julia` (which does install Julia 1.0.1, Nix says that when it is installing it and Julia reports its version as 1.0.1, which makes this even more perplexing) and then installing PyPlot that is causing this error.
