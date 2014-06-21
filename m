From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update picolisp to 3.1.6
Date: Sat, 21 Jun 2014 10:16:19 +0000
Message-ID: <3006.c46749708@nixpkgs.nixlore.dev>
In-Reply-To: <3006@nixpkgs.nixlore.dev>
References: <3006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3006#issuecomment-46749708
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, please take a look at the Nixpkgs manual - derivations are supposed to be split up in different phases: `configurePhase`, `buildPhase`, `installPhase` and more. Doing everything in `buildCommand` isn't very nice.
