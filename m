From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages: Add `hpack` to configure phase
Date: Wed, 19 Apr 2017 11:56:27 +0000
Message-ID: <25010.c295237980@nixpkgs.nixlore.dev>
In-Reply-To: <25010@nixpkgs.nixlore.dev>
References: <25010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25010#issuecomment-295237980
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't we teach `cabal2nix` to recognize when an `hpack` is needed andjust pass `doHpack` to `generic-builder` or whatever?
