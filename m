From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Module system improvements for NixOS as a submodule
Date: Mon, 23 Dec 2019 02:43:45 +0000
Message-ID: <75031.c568334752@nixpkgs.nixlore.dev>
In-Reply-To: <75031@nixpkgs.nixlore.dev>
References: <75031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75031#issuecomment-568334752
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, after some more testing, I can't find a case where https://github.com/NixOS/nixpkgs/pull/75031/commits/ed4c22e202cc6f8c3440f180f0b9d91584947dfb is needed. It seems like replacing `allModules` with `_: modules` in `getSubModules` doesn't make anything fail in my testing. I'm pretty sure this was needed for something though, I added it for a reason, I hope.
