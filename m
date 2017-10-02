From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Automatically generate LUA_PATH
Date: Mon, 02 Oct 2017 08:06:04 +0000
Message-ID: <29957.c333466654@nixpkgs.nixlore.dev>
In-Reply-To: <29957@nixpkgs.nixlore.dev>
References: <29957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29957#issuecomment-333466654
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

propagatedNativeBuildInputs is empty in the shell while. Doesn't a change in the lua52Packages.cjson derivation trigger a rebuild even if linked via `nix-shell -p` ? I've pushed my changes, I need to cool down I am going nuts.
