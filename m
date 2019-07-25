From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OSX: fixDarwinDylibNames should be part of stdenv builder
Date: Thu, 25 Jul 2019 10:27:07 +0000
Message-ID: <21624.c514990181@nixpkgs.nixlore.dev>
In-Reply-To: <21624@nixpkgs.nixlore.dev>
References: <21624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21624#issuecomment-514990181
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think someone needs to make a branch with the default and rebuild a bunch of darwin packages for sanity check, then we can hook up hydra and see what breaks.
