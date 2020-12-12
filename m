From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Go static compilation is broken
Date: Sat, 12 Dec 2020 21:13:14 +0000
Message-ID: <15399.c743879245@nixpkgs.nixlore.dev>
In-Reply-To: <15399@nixpkgs.nixlore.dev>
References: <15399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15399#issuecomment-743879245
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is sufficiently documented in https://nixos.wiki/wiki/Go, let's close this one.

I checked nixpkgs' `doc/languages-frameworks/go.section.md`. This seems to be mostly about the `buildGoModule` and `buildGoPackage` nixpkgs tooling.
