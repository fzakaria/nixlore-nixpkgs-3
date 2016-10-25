From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avro-c++: added support of libcxx with clang
Date: Tue, 25 Oct 2016 09:18:21 +0000
Message-ID: <19832.c255982211@nixpkgs.nixlore.dev>
In-Reply-To: <19832@nixpkgs.nixlore.dev>
References: <19832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19832#issuecomment-255982211
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anyway, there's still the need to choose compiling against stdc++ includes vs libc++ includes.

I think that's better done with overriding stdenv. Check out [stdenv adapters](https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/adapters.nix#L127-L131).
