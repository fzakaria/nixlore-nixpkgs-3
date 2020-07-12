From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perl in current-system by default
Date: Sun, 12 Jul 2020 10:53:43 +0000
Message-ID: <57804.c657205795@nixpkgs.nixlore.dev>
In-Reply-To: <57804@nixpkgs.nixlore.dev>
References: <57804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57804#issuecomment-657205795
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perl is listed in `requiredPackages` in `nixos/modules/config/system-path.nix`.

It might be it's not needed anymore. AFAIK, only some activation and user management scripts use perl, and they should have their shebangs pointing to the nix store.

@lheckemann wanna file a PR and see if anything breaks? ;-)
