From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] souper: 2017-03-07 -> 2017.03.23
Date: Wed, 10 May 2017 20:56:59 +0000
Message-ID: <25683.c300610087@nixpkgs.nixlore.dev>
In-Reply-To: <25683@nixpkgs.nixlore.dev>
References: <25683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25683#issuecomment-300610087
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at how `nix` handles versions further confirms the two are handled equivalently for at least this case: https://github.com/NixOS/nix/blob/795d9b866881871419651081eb112f23b2f5bff5/src/libexpr/names.cc#L44

And regarding force-push, you got it :+1:.
