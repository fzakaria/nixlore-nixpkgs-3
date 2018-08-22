From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Wed, 22 Aug 2018 21:11:36 +0000
Message-ID: <43795.c415181648@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-415181648
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But that's not an all-static Nixpkgs, that's just tediously manually overriding the runtime dependencies of various libraries to their static counterparts. I'm gonna bet that if you try the same for all of Nixpkgs you're gonna have real fun with building something like CMake statically with it's gajillon own dependencies.
