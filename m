From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intero-nix-shim: init at 0.1.0
Date: Thu, 13 Apr 2017 19:00:22 +0000
Message-ID: <24853.c293992238@nixpkgs.nixlore.dev>
In-Reply-To: <24853@nixpkgs.nixlore.dev>
References: <24853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24853#issuecomment-293992238
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we really need import-from-derivation here? This feature has several unpleasant side-effects in Nix/Hydra today and I'd rather not use it for a package that Hydra is going to discover and build.
