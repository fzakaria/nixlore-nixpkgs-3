From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] universal-ctags: include libiconv on darwin
Date: Sat, 30 Sep 2017 17:19:09 +0000
Message-ID: <29938.c333322882@nixpkgs.nixlore.dev>
In-Reply-To: <29938@nixpkgs.nixlore.dev>
References: <29938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29938#issuecomment-333322882
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg I'm not sure how that would work, as we need Nix-level, not just autoconf-level changes? But perhaps I'm missing something.

I've seriously considered trying to build glibc without libiconv, so we can unconditionally use the separate dep everywhere.
