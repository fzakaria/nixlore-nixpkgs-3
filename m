From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package setup hooks are not run in an overriden derivation for added buildInputs
Date: Sun, 14 Aug 2016 22:00:21 +0000
Message-ID: <17732.c239700396@nixpkgs.nixlore.dev>
In-Reply-To: <17732@nixpkgs.nixlore.dev>
References: <17732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17732#issuecomment-239700396
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I remember something ugly about namings of `buildInputs`. Try adding those to `nativeBuildInputs` in `overrideDerivation` and see what happens.
