From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: staging: fetchurl failures
Date: Sat, 15 Jul 2017 17:10:22 +0000
Message-ID: <27406.c315548220@nixpkgs.nixlore.dev>
In-Reply-To: <27406@nixpkgs.nixlore.dev>
References: <27406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27406#issuecomment-315548220
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Oh you mean if `configureFlags` is manually passed in as `null`?

This isn't in Darwin by any chance is it? @luigy and I were fixing a problem where too long argvs to `mv` called a problem in `fetchzip` on that platform. I don't think `fetchurl` would have a similar issue, but just throwing it out there.
