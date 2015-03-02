From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ruby-1.9.3 and bundler install issues
Date: Mon, 02 Mar 2015 23:20:50 +0000
Message-ID: <6577.c76849319@nixpkgs.nixlore.dev>
In-Reply-To: <6577@nixpkgs.nixlore.dev>
References: <6577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6577#issuecomment-76849319
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First, I think we ought to remove the patch level from the Ruby name. Regarding the real issue at hand, I'd suspect removing the Ruby version from the libs should be alright. I don't personally use `nix-env` much, so I'd be interested to hear what others think, or draw inspiration for however things are handled in e.g. Python libraries in NIx.
