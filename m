From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fontconfig: 2.12.6 -> 2.13.92
Date: Sat, 11 Jul 2020 14:23:58 +0000
Message-ID: <73795.c657070928@nixpkgs.nixlore.dev>
In-Reply-To: <73795@nixpkgs.nixlore.dev>
References: <73795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73795#issuecomment-657070928
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should probably be re-evaluated with 2.10 being insecure - I assume we might want to end up using 2.13 as a default, having `$out/etc/fonts/conf.d` pointing to the 2.13 config, and maybe keeping config working for 2.11+2.12 in `$out/etc/fonts/2.11/conf.d`, or did I miss something here?

Context: https://github.com/NixOS/nixpkgs/pull/92919#issuecomment-657055731
