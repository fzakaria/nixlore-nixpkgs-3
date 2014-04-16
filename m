From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc-7.4.2 source tarball in Nix cache has the wrong checksum
Date: Wed, 16 Apr 2014 05:46:13 +0000
Message-ID: <2286.c40565198@nixpkgs.nixlore.dev>
In-Reply-To: <2286@nixpkgs.nixlore.dev>
References: <2286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2286#issuecomment-40565198
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is happening because it's downloading the notice about the domain being blocked.
