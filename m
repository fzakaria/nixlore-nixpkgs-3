From: "musteresel" <musteresel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: C++ binary compiled with -m32 doesn't run outside build environment
Date: Tue, 01 Oct 2019 22:35:53 +0000
Message-ID: <70179.c537260707@nixpkgs.nixlore.dev>
In-Reply-To: <70179@nixpkgs.nixlore.dev>
References: <70179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70179#issuecomment-537260707
X-GitHub-Login: musteresel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using `patchelf 0.9`, this is fixed in at least `patchelf 0.10-pre-20180509` ... so this should be fixed as soon as `patchelf 0.10` hits the repo (I guess that's a massive rebuild, though, so probably only for the next release?)
