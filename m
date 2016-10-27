From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: react-flux can't be built with ghcjs.
Date: Thu, 27 Oct 2016 15:40:17 +0000
Message-ID: <16583.c256680353@nixpkgs.nixlore.dev>
In-Reply-To: <16583@nixpkgs.nixlore.dev>
References: <16583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16583#issuecomment-256680353
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please run `cabal2nix --compiler=ghcjs cabal://react-flu` to generate the build expressions.
