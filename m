From: "rbvermaa" <rbvermaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make `nix-env -qa` include unfree packages
Date: Wed, 07 Jan 2015 16:56:05 +0000
Message-ID: <5628.c69052299@nixpkgs.nixlore.dev>
In-Reply-To: <5628@nixpkgs.nixlore.dev>
References: <5628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5628#issuecomment-69052299
X-GitHub-Login: rbvermaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we should show the unfree packages by default, even on -qa. We should keep nixpkgs as 'free' as possible. I do think however, that we should add a small statement or section to the nixpkgs/nixos manual describing this, and an explanation that if the user wants to use non-free software, how he can accomplish this. 

There will still be people who think that nixpkgs isn't free when such a reference is in the manual, and the sources contains references to unfree software, however, this way we are at least working in the spirit of keeping nixos/nixpkgs as free as possible.
