From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine unstable: 1.9.1 -> 1.9.2
Date: Thu, 04 Feb 2016 13:41:42 +0000
Message-ID: <12730.c179845405@nixpkgs.nixlore.dev>
In-Reply-To: <12730@nixpkgs.nixlore.dev>
References: <12730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12730#issuecomment-179845405
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@a1russel, I updated wine packaging in #12817 to allow usage of the hash update feature in nix 1.11: `nix-prefetch-url pkgs/misc/emulators/wine/sources.nix -A staging`
