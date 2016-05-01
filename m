From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwjs: use correct nwEnv and rpath
Date: Sun, 01 May 2016 17:50:52 +0000
Message-ID: <15133.c216058522@nixpkgs.nixlore.dev>
In-Reply-To: <15133@nixpkgs.nixlore.dev>
References: <15133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15133#issuecomment-216058522
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not really. I'd think you could push `stdenv.cc.cc` into `buildEnv` but I guess it doesn't matter too much. Also, the whole thing would be even cleaner if you could replace `buildEnv` entirely with `makeLibraryPath`. But this is essentially just cosmetics at this point.
