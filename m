From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixUnstable: error - disabled experimental feature
Date: Mon, 17 Feb 2020 09:40:57 +0000
Message-ID: <80332.c586902726@nixpkgs.nixlore.dev>
In-Reply-To: <80332@nixpkgs.nixlore.dev>
References: <80332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80332#issuecomment-586902726
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this is expected. `nix` is now hidden behind an experimental feature flag. So you need to add `experimental-features = nix-command` to nix.conf or pass `--experimental-features nix-command`.
