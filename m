From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix error: undefined variable 'goPackages'
Date: Fri, 25 Oct 2019 23:48:31 +0000
Message-ID: <71848.c546546264@nixpkgs.nixlore.dev>
In-Reply-To: <71848@nixpkgs.nixlore.dev>
References: <71848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71848#issuecomment-546546264
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not a go programmer but I have packaged some Go program: there's no such attribute, not anymore at least.

The preferred method to package Go programs are Go *modules* and Nix takes care of gathering all the depedencies , so I don't think a set of packages is even needed. Same for Legacy Go programs, which use a `deps.nix` generated file with dependencies.
