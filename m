From: "dourvaris" <dourvaris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update libmemcached osx sha256 hash
Date: Fri, 06 May 2016 07:37:43 +0000
Message-ID: <15231.c217371331@nixpkgs.nixlore.dev>
In-Reply-To: <15231@nixpkgs.nixlore.dev>
References: <15231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15231#issuecomment-217371331
X-GitHub-Login: dourvaris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just did nix-prefetch-url https://raw.githubusercontent.com/Homebrew/Homebrew/bfd4a0a4626b61c2511fdf573bcbbc6bbe86340e/Library/Formula/libmemcached.rb

and the hash is 1nvxwdkxj2a2g39z0g8byxjwnw4pa5xlvsmdk081q63vmfywh7zb, which seems correct, so the problem must be somewhere else.
