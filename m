From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mono: 4.0.1 -> 4.0.2.5 + add ability to build mono from git using
Date: Mon, 06 Jul 2015 10:03:56 +0000
Message-ID: <8499.c118792542@nixpkgs.nixlore.dev>
In-Reply-To: <8499@nixpkgs.nixlore.dev>
References: <8499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8499#issuecomment-118792542
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't ever _need_ something to be in nixpkgs but it seems common practice to include various version of the same package in nixpkgs when that's useful.  Seems like it could be useful to other to be able to build both stable and unstable versions of Mono.  That's especially true now given that stable version contains a nasty bug: https://github.com/fsharp/fsharp/issues/426#issuecomment-114983418
