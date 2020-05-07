From: "mothsART" <mothsART@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gspeech: init at 0.9.2
Date: Thu, 07 May 2020 10:38:33 +0000
Message-ID: <86641.c625173908@nixpkgs.nixlore.dev>
In-Reply-To: <86641@nixpkgs.nixlore.dev>
References: <86641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86641#issuecomment-625173908
X-GitHub-Login: mothsART
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks to all: i use "wrapProgram" now and gspeech is working like a charm.

@NinjaTrappeur : this package is a fork of a fork, i'm aware of it.
Firstable, i've evolved gSpeech because I participate to a french Linux distribution (educative), who's naming Primtux : https://primtux.fr/

Last at least one year, the creator of Gspeech redirect to the fork : https://github.com/tuxmouraille/gSpeech/issues/4#issuecomment-454307959

I've pushed 2 PR to lusum repo, merged by him after a long time but reworked behind without PEP8, an ugly monolitic code...

My goal was to refactor for bring unit and fonctionnal test with CI, flake8 compatibility, add some algorithms and dictionnary to perform tts quality (french tts first), upgrade to python3 and gtk3, adapt for better debian and nix packaging etc.

Doing all of this in upstream would have taken me a lot longer and a lot of uncertainty.
If the project would have been more dynamic, I would probably have acted differently.
