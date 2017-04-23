From: "asppsa" <asppsa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: fix php-config header file paths
Date: Sun, 23 Apr 2017 15:42:26 +0000
Message-ID: <24648.c296452066@nixpkgs.nixlore.dev>
In-Reply-To: <24648@nixpkgs.nixlore.dev>
References: <24648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24648#issuecomment-296452066
X-GitHub-Login: asppsa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@calbrecht, I see what you mean now.  I think this is actually an issue in NixOS.  When I do the `nix-env --install` on my Archlinux system, running Nix 1.11.7, the bin files in the dev package are added to the path.  When I do the same thing in NixOS 17.03 (running Nix 1.11.8), the dev packages are not installed!  I think this may be related to [issue#24717](https://github.com/NixOS/nixpkgs/issues/24717)
