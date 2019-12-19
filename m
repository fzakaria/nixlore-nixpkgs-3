From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: rosie
Date: Thu, 19 Dec 2019 16:33:04 +0000
Message-ID: <73921.c567563754@nixpkgs.nixlore.dev>
In-Reply-To: <73921@nixpkgs.nixlore.dev>
References: <73921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73921#issuecomment-567563754
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But while I do that, you can have a play with https://github.com/KoviRobi/nixpkgs/tree/rosie-init-at-1.2.1 (it's a hack of a package, but it seems to work, let me know if things are broken). Just clone that repo, and in the repo root directory do `nix-env -f . -iA rosie`.
