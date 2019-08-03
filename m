From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: enable `__structuredAttrs` in `stdenv.mkDerivation`
Date: Sat, 03 Aug 2019 21:44:57 +0000
Message-ID: <65686.c517956695@nixpkgs.nixlore.dev>
In-Reply-To: <65686@nixpkgs.nixlore.dev>
References: <65686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65686#issuecomment-517956695
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have time to progress further for now. Building `stdenv` partly suceeds to build in my branch, in the sense that as far as I can see the only problem is that I have a problem with input ordering or similar so that the bootstrap tools are referenced instead of stuff built during stdenv bootstrapping. but didn't manage to debug that further until now.

I know @matthewbauer, @Ericson2314 and @edolstra at least were interested in this too.
