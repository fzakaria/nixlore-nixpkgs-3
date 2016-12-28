From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hydra not building - known issue, but no warning in manual for hydra
Date: Wed, 28 Dec 2016 00:45:42 +0000
Message-ID: <21424.c269404101@nixpkgs.nixlore.dev>
In-Reply-To: <21424@nixpkgs.nixlore.dev>
References: <21424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21424#issuecomment-269404101
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you are right, not to update the manual every time stuff breaks - as long as breakage isn't something so common, that it is expected to happen every now and then. in that case you should at least mark stuff experimental or broken.

@joachifm @domenkozar : if you point me into a direction, how to at least update the docs that this is unsupported/-stable/whatever and add some pointers how to try and fix breakage on affected setups, i'm glad to write that part to the docs, to be included as long as this remains an issue affecting every other release. at least as long as https://github.com/NixOS/hydra/issues/322 is open, i think we should be including a warning in the official docs for hydra.
