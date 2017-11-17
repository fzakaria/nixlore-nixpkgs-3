From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ckb: currently broken due to recent Qt5 changes
Date: Fri, 17 Nov 2017 01:28:24 +0000
Message-ID: <30519.c345117476@nixpkgs.nixlore.dev>
In-Reply-To: <30519@nixpkgs.nixlore.dev>
References: <30519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30519#issuecomment-345117476
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> nix-build -A ckb
> result/bin/ckb
> ```
This may work, but currently it is not supported for Qt applications. Also the unfortunate best practice on NixOS is not to install Qt into the user profile at all, so do not try `nix-env -iA ckb`, or use this workaround: https://github.com/NixOS/nixpkgs/issues/30551#issuecomment-343707838
