From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inconsistent and sprawly NixOS image/system builder scripts
Date: Sun, 08 Nov 2020 09:16:21 +0000
Message-ID: <23052.c723550257@nixpkgs.nixlore.dev>
In-Reply-To: <23052@nixpkgs.nixlore.dev>
References: <23052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23052#issuecomment-723550257
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still important, stale bot :)

@copumpkin I'm the maintainer of the [builds.sr.ht](https://builds.sr.ht/) [NixOS image](https://man.sr.ht/builds.sr.ht/compatibility.md#nixos), and we need UID/GID/mode support in `contents` to set some user configuration files. I could send a patch to fix annoyance n°1 for the `make-disk-image.nix` script. Would you accept such a change? Or would you prefer all the builders to be unified first?
