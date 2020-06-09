From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpiboot-unstable: 2018-03-27 -> 2020-02-17
Date: Tue, 09 Jun 2020 06:31:44 +0000
Message-ID: <88174.c641062770@nixpkgs.nixlore.dev>
In-Reply-To: <88174@nixpkgs.nixlore.dev>
References: <88174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88174#issuecomment-641062770
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Very sorry about the delay in reviewing! To be honest, I don't actually have a NixOS system or Raspberry Pi handy anymore to test this change. @dezgeg @tavyc would either of you be up to take over maintaining this package?

Yes, someone with a RPi at hand would be really useful for testing this. :)

On the other hand: If you got some other Linux System (maybe even WSL2) with Nix installed you can at least test compilation and invocation with `nix-shell -p nixpkgs-review --run "nixpkgs-review 88174"`.
 
> Also note that #88174 appears to bump `rpiboot-unstable`'s version as well.

Don't worry, this will resolve automagically. ;)
