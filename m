From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Agda fails to build due to equivalence-0.3.3 dependency failing to build
Date: Wed, 09 Jan 2019 15:25:33 +0000
Message-ID: <53396.c452735649@nixpkgs.nixlore.dev>
In-Reply-To: <53396@nixpkgs.nixlore.dev>
References: <53396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53396#issuecomment-452735649
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agda itself has a bunch of problems compiling with GHC 8.6, we should probably just pin the version of Agda to an 8.4 version until they do a new release.
