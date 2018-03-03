From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add enableIfSupported helper
Date: Sat, 03 Mar 2018 14:37:11 +0000
Message-ID: <36226.c370151958@nixpkgs.nixlore.dev>
In-Reply-To: <36226@nixpkgs.nixlore.dev>
References: <36226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36226#issuecomment-370151958
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I'm :+1: on making those things explicit, I'm :-1: on `null`s.

I would love to hear any comments about my issue with `null`s from https://github.com/NixOS/nixpkgs/issues/35906#issuecomment-369465393

Why not `platformBuildInputs`? Its even more explicit than this and the impl can be changed at will in stdenv.mkDerivation and not by search and replace in the whole nixpkgs.
