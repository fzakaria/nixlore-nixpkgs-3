From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Darkcoin 0.10.99.99 -> Dash 0.12.0.55
Date: Mon, 09 Nov 2015 17:46:35 +0000
Message-ID: <10772.c155137356@nixpkgs.nixlore.dev>
In-Reply-To: <10772@nixpkgs.nixlore.dev>
References: <10772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10772#issuecomment-155137356
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, we already have that shell called "dash", so nix-env might replace one with the other. Hmm, I forgot: it would perhaps even attempt to "upgrade" from one to the other. We should better change the name, I think.

Any ideas for a better name? Other distros use "dash" for the shell, so we should keep that one for it.
