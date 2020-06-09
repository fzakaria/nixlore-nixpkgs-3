From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages: add crowbar, enable crowbar tests
Date: Tue, 09 Jun 2020 19:44:07 +0000
Message-ID: <88475.c641530844@nixpkgs.nixlore.dev>
In-Reply-To: <88475@nixpkgs.nixlore.dev>
References: <88475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88475#issuecomment-641530844
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably not, since then builds will timeout all the time, although it'd be nice to have `eqaf` tests since it is kind of a security sensitive library. Hydra has a build timeout right?

Also it'd be really frustrating to use that library with ocaml versions where there are no prebuild binaries since you can't disable the tests easily then.
