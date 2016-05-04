From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Additional travis checks
Date: Wed, 04 May 2016 01:09:26 +0000
Message-ID: <15118.c216714011@nixpkgs.nixlore.dev>
In-Reply-To: <15118@nixpkgs.nixlore.dev>
References: <15118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15118#issuecomment-216714011
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about not building the manuals & just do `nix-build nixos/release.nix -A options`? Or maybe `manpages.x86_64-linux`.
