From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv, treewide: Better configure platforms
Date: Wed, 24 Apr 2019 17:30:55 +0000
Message-ID: <60166.c486344523@nixpkgs.nixlore.dev>
In-Reply-To: <60166@nixpkgs.nixlore.dev>
References: <60166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60166#issuecomment-486344523
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth Hmm does that mean everything all the way down is screwed up, or I just need to cherry-pick your perl fix? Perl doesn't use autoconf so I wouldn't expect `build_alias` and friends to work.
