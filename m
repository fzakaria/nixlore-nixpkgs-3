From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] Rust: 1.9.0 -> 1.10.0
Date: Sat, 09 Jul 2016 17:57:29 +0000
Message-ID: <16807.c231547048@nixpkgs.nixlore.dev>
In-Reply-To: <16807@nixpkgs.nixlore.dev>
References: <16807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16807#issuecomment-231547048
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dvc94ch good job with the previous refactor by the way. This has gotten a lot better since I last touched it a year or two ago!

I'm confused by the link---I assume you were mentioning the "(or stable in the future, probably after the next release)" parenthetical? I asked on IRC and was told that everything is indeed built from the last release, and for random master commits / nightly, the "last release" is the last beta.   

> some other cool stuff to be done is using cargo to actually build rustc and putting cargo packages into separate store paths instead of grouping them all into one. I won't be getting round to this since I'm currently working on other awesome projects, there so many of them!!

Oh great! do you have a link? I am very excited for these sorts of things.
