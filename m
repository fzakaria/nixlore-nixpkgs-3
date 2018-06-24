From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NIX_ENFORCE_PURITY breaks `ekam` in hard to diagnose ways
Date: Sun, 24 Jun 2018 09:13:49 +0000
Message-ID: <13532.c399741806@nixpkgs.nixlore.dev>
In-Reply-To: <13532@nixpkgs.nixlore.dev>
References: <13532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13532#issuecomment-399741806
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, upon re-trying `ekam` in a nix-shell, this doesn't appear to be an issue any more. Also, https://github.com/NixOS/nix/commit/48858ad5cabd03976330dff3d7aaa3d949ca09d6 implies it's not necessary to set `NIX_ENFORCE_PURITY` from `nix-shell`, so I'll believe it.
