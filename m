From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkvtoolnix: 8.4.0 -> 8.9.0
Date: Sat, 12 Mar 2016 17:50:01 +0000
Message-ID: <13742.c195780022@nixpkgs.nixlore.dev>
In-Reply-To: <13742@nixpkgs.nixlore.dev>
References: <13742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13742#issuecomment-195780022
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj: Using nix-build with `--option build-use-chroot` won't work here and it will build _without_ chroot. So you either have to set `build-use-chroot` in your `nix.conf` or not use the daemon _at all_ and write directly to the store.
