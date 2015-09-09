From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: First-class Nix knowledge of reproducible builds
Date: Wed, 09 Sep 2015 12:42:56 +0000
Message-ID: <9731.c138897182@nixpkgs.nixlore.dev>
In-Reply-To: <9731@nixpkgs.nixlore.dev>
References: <9731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9731#issuecomment-138897182
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's way more complicated than that. If you want to be sure the build is binary deterministic, you need at least two different environments that differ in a lot of things and then you can compare the results.
