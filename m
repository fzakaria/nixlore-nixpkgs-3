From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS manual on one page, please
Date: Mon, 04 May 2015 14:03:19 +0000
Message-ID: <7607.c98716991@nixpkgs.nixlore.dev>
In-Reply-To: <7607@nixpkgs.nixlore.dev>
References: <7607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7607#issuecomment-98716991
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edwtjo How about generating an index on build time, throw that into a derivation and access it when the docs are opened? Then there could even be a small command line utility for quick search or something.
