From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incompatible services.phpfpm change
Date: Tue, 26 Jul 2016 13:48:23 +0000
Message-ID: <17253.c235272650@nixpkgs.nixlore.dev>
In-Reply-To: <17253@nixpkgs.nixlore.dev>
References: <17253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17253#issuecomment-235272650
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I understand that proposal correctly, I don't think it's sufficient. I think a configuration.nix file should not break between release N and release N+1.

Right, I don't know the policy for option changes but AFAIK there are a few documented incompatible changes coming with each [release](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-1603.xml#L119).

While modules are moving fast it might be difficult, but this could be a good occasion to set guidelines regarding incompatible changes in options.
