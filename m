From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Fri, 14 Jul 2023 08:01:23 +0000
Message-ID: <43795.c1635462221@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-1635462221
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Improved README that explains relation to pkgsStatic

Thanks for that! I keep forgetting these details, it’s good to have them written down.

Is it worth adding “If the package you care about builds statically using nixpkgs’s `pkgStatic`, just use that”, or would there be benefits from using `static-haskell-nix` even then?
