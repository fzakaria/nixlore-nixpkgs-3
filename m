From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix doesn't like the hardened profile
Date: Wed, 03 Jul 2019 16:57:08 +0000
Message-ID: <64078.c508174492@nixpkgs.nixlore.dev>
In-Reply-To: <64078@nixpkgs.nixlore.dev>
References: <64078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64078#issuecomment-508174492
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot to mention that ` security.allowUserNamespaces = mkDefault false;` is incompatible with nix sandboxing(also why?)
