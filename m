From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add ACME maintainers team
Date: Mon, 20 Apr 2020 11:49:51 +0000
Message-ID: <85589.c616501534@nixpkgs.nixlore.dev>
In-Reply-To: <85589@nixpkgs.nixlore.dev>
References: <85589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85589#issuecomment-616501534
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cc @grahamc; would it be possible to have an @NixOS/acme-maintainers team generated from this for ccs? I'm not sure if ofborg supports automatically pinging maintainers of a test/module, and having automatically generated *-maintainers GitHub teams seems like something that would be useful in general.

The PR by @jtojnar that added maintainer teams has an experiment at https://github.com/NixOS/ofborg/pull/421, but something like that was for sure planned/we were interested in doing this. I asked graham before and I don't believe `meta.maintainers` will be automatically pinged in modules. Can't remember about nixos tests.
