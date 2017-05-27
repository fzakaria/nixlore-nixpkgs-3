From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factorio: 0.15.1 -> 0.15.16
Date: Sat, 27 May 2017 20:18:56 +0000
Message-ID: <26163.c304474343@nixpkgs.nixlore.dev>
In-Reply-To: <26163@nixpkgs.nixlore.dev>
References: <26163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26163#issuecomment-304474343
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-hash` will get you both kinds of hashes. I usually just manually download each release then run something like `nix-prefetch-url file://$HOME/Downloads/factorio_headless_x64_0.15.16.tar.xz  --name factorio_headless_x64-0.15.16.tar.xz` and the same for `alpha`.
