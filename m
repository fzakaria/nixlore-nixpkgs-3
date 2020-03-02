From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/virtualbox-image: format bool params to on/off
Date: Mon, 02 Mar 2020 02:43:57 +0000
Message-ID: <80807.c593193705@nixpkgs.nixlore.dev>
In-Reply-To: <80807@nixpkgs.nixlore.dev>
References: <80807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80807#issuecomment-593193705
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh yeah, using something like `makeScope` so that the behavior can be overridden sounds more idiomatic

Let’s keep it simple and pass these as attributes like `mkValueString` here:

https://github.com/NixOS/nixpkgs/blob/bf62a76f2b0d44d2ff7922cf2c0a3f43a4a15173/lib/generators.nix#L62-L65
