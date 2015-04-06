From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable channel hasn't updated in over a month
Date: Mon, 06 Apr 2015 16:05:17 +0000
Message-ID: <7083.c90125983@nixpkgs.nixlore.dev>
In-Reply-To: <7083@nixpkgs.nixlore.dev>
References: <7083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7083#issuecomment-90125983
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wkennington yeah `simple` test failure is most probably related to Nix bump.

The rest of the installer tests (32 bit ones) are broken by https://github.com/NixOS/nixpkgs/commit/72c6afe9ec7584ca5eaa56450c492efa8ce5576a (according to git bisect)
