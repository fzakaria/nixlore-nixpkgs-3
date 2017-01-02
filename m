From: "Abdillah" <Abdillah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Subsequent nixos-rebuild switch fails on wrongly modified nix.conf
Date: Mon, 02 Jan 2017 12:07:39 +0000
Message-ID: <21576.c269964412@nixpkgs.nixlore.dev>
In-Reply-To: <21576@nixpkgs.nixlore.dev>
References: <21576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21576#issuecomment-269964412
X-GitHub-Login: Abdillah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While `nix-env` and friends able to receive `--option`, `nixos-rebuild switch` can't. I haven't find anyway to recover without `nixos-rebuild` (without reboot, of course). Thanks for the hint note.
