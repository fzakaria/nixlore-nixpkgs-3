From: "GRBurst" <GRBurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart: 2.0.0 -> 2.7.1 (stable) + 2.0.0 -> 2.8.0-dev.10.0 (dev)
Date: Thu, 27 Feb 2020 10:57:27 +0000
Message-ID: <78475.c591909804@nixpkgs.nixlore.dev>
In-Reply-To: <78475@nixpkgs.nixlore.dev>
References: <78475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78475#issuecomment-591909804
X-GitHub-Login: GRBurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You need to update the versions in all-packages.nix, or I can't build the dev versions etc.
> 
> ```
> 
>   dart = callPackage ../development/interpreters/dart { };
>   dart_stable = dart.override { version = "2.0.0"; };
>   dart_old = dart.override { version = "1.24.3"; };
>   dart_dev = dart.override { version = "2.0.0-dev.26.0"; };
> ```
> 
> it'll fail with `error: unsupported version/system: 2.0.0-dev.26.0/x86_64-linux` for example on `dart_dev`.

Good to have you on board :-)
I see - did not updated `all-packages.nix` after the updates appropriately 👍
