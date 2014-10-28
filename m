From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hammer - new package
Date: Tue, 28 Oct 2014 10:23:50 +0000
Message-ID: <4694.c60734941@nixpkgs.nixlore.dev>
In-Reply-To: <4694@nixpkgs.nixlore.dev>
References: <4694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4694#issuecomment-60734941
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that the `installPhase` of the `default.nix` is not being called. As it should quite obviously not be calling `make`.
