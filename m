From: "stesie" <stesie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package `azure-cli` (aka, the new python one)
Date: Thu, 06 Sep 2018 17:30:05 +0000
Message-ID: <40073.c419177203@nixpkgs.nixlore.dev>
In-Reply-To: <40073@nixpkgs.nixlore.dev>
References: <40073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40073#issuecomment-419177203
X-GitHub-Login: stesie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, just wanted to let you know that I've started packaging azure-cli 2, ... the good news is that it's already working: https://github.com/stesie/nixpkgs/tree/azure-cli
... use `python36Packages.azure-cli` there, `$out/bin/az` is callable, lists sub-commands and the commands I've tested all worked (though I haven't tested the whole bunch of modules)

Yet packaging needs some more love, currently packaging works only with wheel 0.30.0, hence I've provided a `buildPythonPackageOnWheel0_30_0` for the moment, yet I think it's ugly as hell and I wanna get rid of it.

If anyone of you got ideas on how, let me know ... 

othrewise feedback welcome :)
