From: "chrissound" <chrissound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cffi under virtualenv fails to compile
Date: Wed, 03 Jul 2019 21:08:40 +0000
Message-ID: <11330.c508255654@nixpkgs.nixlore.dev>
In-Reply-To: <11330@nixpkgs.nixlore.dev>
References: <11330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11330#issuecomment-508255654
X-GitHub-Login: chrissound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running this via `nix-shell -p libffi` worked while just installing the `libffi` via `nix-env -i` did not strangely..
