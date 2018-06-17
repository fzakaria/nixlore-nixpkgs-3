From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv.cc: use libc++ as default c++ standard library on darwin
Date: Sun, 17 Jun 2018 05:12:23 +0000
Message-ID: <41589.c397855283@nixpkgs.nixlore.dev>
In-Reply-To: <41589@nixpkgs.nixlore.dev>
References: <41589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41589#issuecomment-397855283
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 can you elaborate on the `pkg-config` wrapper you have in mind?

According to @orivej  in #42059 and @matthewbauer above it should be ok to have two different derivations for clang, one for use in a nix environment and one outside, so I will be looking at doing that, is that related?
