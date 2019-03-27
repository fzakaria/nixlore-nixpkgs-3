From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix futhark build on Darwin
Date: Wed, 27 Mar 2019 23:02:21 +0000
Message-ID: <53523.c477379652@nixpkgs.nixlore.dev>
In-Reply-To: <53523@nixpkgs.nixlore.dev>
References: <53523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53523#issuecomment-477379652
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I see, no I'm not on darwin.

@jacereda Do you have `gcc` or `clang` in your `PATH` though? Because that's another thing the wrapper does for you. Try compiling a Futhark program with `export PATH=""` beforehand
