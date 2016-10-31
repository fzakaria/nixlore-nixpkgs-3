From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: Preserve config and other arguments when recurring, while preventing information leak
Date: Mon, 31 Oct 2016 19:17:05 +0000
Message-ID: <19940.c257392060@nixpkgs.nixlore.dev>
In-Reply-To: <19940@nixpkgs.nixlore.dev>
References: <19940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19940#issuecomment-257392060
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp it would be nice to hear why you don't like the other changes. For me they are all related--with `mkPackages` we can hide information `stdenv.nix` and `allPackages.nix` don't need to directly observe. That of course means the argument lists grow apart.
