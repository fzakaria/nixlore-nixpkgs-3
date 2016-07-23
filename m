From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "nix-shell" requires "bash" runtime dependency
Date: Sat, 23 Jul 2016 14:57:37 +0000
Message-ID: <9393.c234722449@nixpkgs.nixlore.dev>
In-Reply-To: <9393@nixpkgs.nixlore.dev>
References: <9393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9393#issuecomment-234722449
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, so nix should be built with nix so that it can rely on an already existing storepath of bash when executing nix-shell.
Not sure how feasible that is.
