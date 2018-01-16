From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Avoid package attributes starting with a digit
Date: Tue, 16 Jan 2018 11:21:02 +0000
Message-ID: <33897.c357930617@nixpkgs.nixlore.dev>
In-Reply-To: <33897@nixpkgs.nixlore.dev>
References: <33897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33897#issuecomment-357930617
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other package managers do not avoid names starting with digits:
- http://gpo.zugaina.org/net-nds/389-ds-base
- https://aur.archlinux.org/packages/389-ds-base/

It seems that this issue is better addressed in Nix rather than in Nixpkgs: `[ 2bwm ]` should not be parsed as `[ 2 bwm ]`.
