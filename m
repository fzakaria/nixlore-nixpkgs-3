From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quaternion: update, libquotient: init
Date: Mon, 13 Apr 2020 19:49:24 +0000
Message-ID: <84160.c613064862@nixpkgs.nixlore.dev>
In-Reply-To: <84160@nixpkgs.nixlore.dev>
References: <84160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84160#issuecomment-613064862
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. Why should it be `libquotient`? It seems to be `libQuotient` everywhere in the source and the cmake name is capitalized as well: `project(Quotient VERSION "${API_VERSION}.0" LANGUAGES CXX)`.

I'm not really a fan of the mixed-case name myself, but I figured it was better to call that package what it's called upstream. I think it prevents cases of someone coming along and saying "oh, where is libQuotient, it's not here, I'll package it... oh wait it's already packaged as libquotient", which just happened to me with `libturbojpeg`/`libjpeg_turbo`.

Is there a convention here we follow or am I reading the situation wrong? Thanks!
