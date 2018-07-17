From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] [WIP] Doxygen Docs for Nixpkgs Internals
Date: Tue, 17 Jul 2018 19:40:25 +0000
Message-ID: <34558.c405703246@nixpkgs.nixlore.dev>
In-Reply-To: <34558@nixpkgs.nixlore.dev>
References: <34558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34558#issuecomment-405703246
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to close this as I no longer have the time to work on it. 
May pursue it in the future by using the Nix Lex/Yacc {see [parser.y](https://github.com/NixOS/nix/blob/master/src/libexpr/parser.y), [lexer.l](https://github.com/NixOS/nix/blob/master/src/libexpr/lexer.l)} parser to write a frontend for Sphinx, or maybe create a standalone tool "NixDoc" in the same vein as rustdoc
