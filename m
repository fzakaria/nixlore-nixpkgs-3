From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/meta.xml: don't encourage users to add a meta.version attribute
Date: Wed, 06 Jan 2016 08:30:55 +0000
Message-ID: <12156.c169266053@nixpkgs.nixlore.dev>
In-Reply-To: <12156@nixpkgs.nixlore.dev>
References: <12156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12156#issuecomment-169266053
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the argument for smashing version into name, and then having to heuristically sniff it back out every time?

I know one use case for parsing it &ndash; getting name and version just from a path, e.g. `$ nix-env -i ./result` or `$ nix-env -i /nix/store/foo`. Of course, we _could_ introduce `$out/nix-support/meta.nix` or something similar.
