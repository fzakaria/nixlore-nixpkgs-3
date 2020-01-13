From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packagekit not compiling with Nix-backend enabled
Date: Mon, 13 Jan 2020 00:15:39 +0000
Message-ID: <21230.c573474282@nixpkgs.nixlore.dev>
In-Reply-To: <21230@nixpkgs.nixlore.dev>
References: <21230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21230#issuecomment-573474282
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, packagekit at least builds w/Nix these days, tested while updating to 1.1.13 but likely has built for some time now. (cc #77498).

Not sure status of packagekit service when enabling the `nix` backend (which the NixOS module presently sets to `test_noop`--somethign like [this](https://github.com/dtzWill/nixpkgs/commit/f463191d4fcac6371a89e5cec5b4590eefe276ba) should enable the right backends, for testing?)... anyone know its status?
