From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia-1.3.0 version bump
Date: Mon, 27 Jan 2020 14:44:03 +0000
Message-ID: <74338.c578781273@nixpkgs.nixlore.dev>
In-Reply-To: <74338@nixpkgs.nixlore.dev>
References: <74338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74338#issuecomment-578781273
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I managed to build 1.3.0 locally. However, I only managed to build the Julia binary that ships all the dependencies. It's this one: https://github.com/JuliaLang/julia/releases/download/v1.3.0/julia-1.3.0-full.tar.gz

Building with the bundled dependencies, then (over time) checking which of them can be replaced with system ones sounds like a good plan.

And it's definitely better to have a build based on bundled dependencies than none…

Thanks for your efforts!
