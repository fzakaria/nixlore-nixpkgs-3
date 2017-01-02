From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Subsequent nixos-rebuild switch fails on wrongly modified nix.conf
Date: Mon, 02 Jan 2017 03:55:35 +0000
Message-ID: <21576.c269932618@nixpkgs.nixlore.dev>
In-Reply-To: <21576@nixpkgs.nixlore.dev>
References: <21576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21576#issuecomment-269932618
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

note: in this particular case, you might have been able to recover by passing `--option auto-optimise-store true` to your nix commands while trying to recover
