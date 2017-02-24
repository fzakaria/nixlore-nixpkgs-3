From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove myEnvFun
Date: Fri, 24 Feb 2017 15:24:19 +0000
Message-ID: <18315.c282318305@nixpkgs.nixlore.dev>
In-Reply-To: <18315@nixpkgs.nixlore.dev>
References: <18315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18315#issuecomment-282318305
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wizeman you could define your environments in just one file, even in your `configuration.nix`, and add your envs to the Nixpkgs tree with say `packageOverrides`.

Anyway, `nix-shell` executes a `shellHook` which I don't think is always desirable.
