From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: fix on darwin
Date: Tue, 29 Dec 2015 19:13:12 +0000
Message-ID: <11798.c167855985@nixpkgs.nixlore.dev>
In-Reply-To: <11798@nixpkgs.nixlore.dev>
References: <11798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11798#issuecomment-167855985
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't quite follow what you mean by "closest". I looked at the `out` path of `/nix/store/9zf63nb5x5dy7lznf2xdfh5ba0fdki8g-clang-wrapper-3.6.2.drv` (mentioned in the `stdenv` derivation's tree), and `bootstrap-tools` didn't show up there, but I"m not sure if that's the same thing.
