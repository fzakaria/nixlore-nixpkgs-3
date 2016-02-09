From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell: what is needed to get -p to work? Are there extra implicit packages?
Date: Tue, 09 Feb 2016 04:36:34 +0000
Message-ID: <12880.c181707104@nixpkgs.nixlore.dev>
In-Reply-To: <12880@nixpkgs.nixlore.dev>
References: <12880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12880#issuecomment-181707104
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure about 2), but to get into the shell with builder parameters do `nix-shell -A folly`
