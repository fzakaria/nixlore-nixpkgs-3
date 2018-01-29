From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv fixupPhase breaks packages for which $out isn't a directory
Date: Mon, 29 Jan 2018 21:37:02 +0000
Message-ID: <34366.c361394950@nixpkgs.nixlore.dev>
In-Reply-To: <34366@nixpkgs.nixlore.dev>
References: <34366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34366#issuecomment-361394950
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, any more general solution to this is sketchy cause we don't want to either sneakily move things around or drop `nix-support` items.
