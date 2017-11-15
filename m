From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: On Darwin, Haskell packages that use hsc2hs cannot be built with GHCJS due to missing libiconv
Date: Wed, 15 Nov 2017 17:09:38 +0000
Message-ID: <25665.c344660988@nixpkgs.nixlore.dev>
In-Reply-To: <25665@nixpkgs.nixlore.dev>
References: <25665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25665#issuecomment-344660988
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin-only libiconv deps are common, but we'll need to dive in to what exactly needs it here to put the dep in the right spot.
