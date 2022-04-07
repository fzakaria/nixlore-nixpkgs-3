From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Thu, 07 Apr 2022 23:47:17 +0000
Message-ID: <43795.c1092306617@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-1092306617
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @sternenseemann @rnhmjoj I received a question today whether it would make sense to move all .a files in nixpkgs to .static outputs.

I always though the standard package set is supposed to contain only dynamically linked binaries and shared objects. So, static libraries could go either to a `.dev` argument or accessible via the `pkgsStatic` overlay. Anyway, it doesn't look like there's a consensus on this.

See also: https://github.com/NixOS/nixpkgs/issues/164141
