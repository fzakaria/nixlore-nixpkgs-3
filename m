From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: collisions with (python?) buildEnv
Date: Thu, 26 Nov 2015 14:24:45 +0000
Message-ID: <11261.c159926863@nixpkgs.nixlore.dev>
In-Reply-To: <11261@nixpkgs.nixlore.dev>
References: <11261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11261#issuecomment-159926863
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aragnon just run `nix-store -q --graph /nix/store/gsnxjynihklp6ca3k81y7kzidg0cy65z-python-2.7.10-env.drv | grep requests-1`
