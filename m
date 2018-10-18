From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Set CMAKE_SYSTEM_* for cross compiling
Date: Thu, 18 Oct 2018 18:07:10 +0000
Message-ID: <48602.c431107461@nixpkgs.nixlore.dev>
In-Reply-To: <48602@nixpkgs.nixlore.dev>
References: <48602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48602#issuecomment-431107461
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome!! Small nit, the "doubles" changes can be tested in `lib/tests/systems.nix`

I was about to mention `lib/systems/for-meta.nix`, too, but turns out you are just cleaning up after my sloppiness! https://github.com/NixOS/nixpkgs/commit/d9a1800239620425ef3608487f87002b1a4d1437

CC @aneeshusa, let's use your nix-level hook for this next! (And also merge your cmake changes that use it :) )
