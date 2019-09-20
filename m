From: "sir4ur0n" <sir4ur0n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [request/idea] yakyak (hangouts app, electron)
Date: Fri, 20 Sep 2019 08:06:17 +0000
Message-ID: <55289.c533453943@nixpkgs.nixlore.dev>
In-Reply-To: <55289@nixpkgs.nixlore.dev>
References: <55289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55289#issuecomment-533453943
X-GitHub-Login: sir4ur0n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, just wanted to drop by and see if anyone is still working on it?
I'm pretty new to Nix[pkgs|OS] but I have the same need.

I tried to write a naive derivation using the binary, but it fails with missing (I guess) runtime libraries.
I also tried from source (NodeJS + Gulp project) but I have to admit it seems pretty complex for a noob to write such a derivation.

I can try again but I definitely need guidance :disappointed: 

For the binary problem, I've read things around `patchELF` but this is pretty obscure to me, even with Nix doc on the matter :cry:
