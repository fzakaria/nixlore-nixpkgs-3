From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NIX_ENFORCE_PURITY breaks `ekam` in hard to diagnose ways
Date: Sun, 24 Jun 2018 03:33:13 +0000
Message-ID: <13532.c399726344@nixpkgs.nixlore.dev>
In-Reply-To: <13532@nixpkgs.nixlore.dev>
References: <13532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13532#issuecomment-399726344
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's still one part of this which isn't solved, and which I can't explain. Why doesn't `NIX_ENFORCE_PURITY` get set in a `nix-shell`, with or without `--pure`?
