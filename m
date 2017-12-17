From: "dylex" <dylex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnutls-3.6.1 checks fail on CentOS 7
Date: Sun, 17 Dec 2017 19:59:36 +0000
Message-ID: <32767.c352281114@nixpkgs.nixlore.dev>
In-Reply-To: <32767@nixpkgs.nixlore.dev>
References: <32767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32767#issuecomment-352281114
X-GitHub-Login: dylex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, yeah, I'm **not** using sandboxing. I'm not sure why nix-info thinks I am.

Look like it might be because it doesn't understand my `$NIX_STORE_DIR` and `$NIX_STATE_DIR` (`/mnt/home/sw/nix/{store,state}`) settings.
