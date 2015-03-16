From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rebuild fails due to initrd-kmod-blacklist-ubuntu
Date: Mon, 16 Mar 2015 19:21:34 +0000
Message-ID: <6628.c81883020@nixpkgs.nixlore.dev>
In-Reply-To: <6628@nixpkgs.nixlore.dev>
References: <6628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6628#issuecomment-81883020
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record, re-installing NixOS (from the current one, not a live cd) gave me lot of `Exec format error`s, so doing `nix-store --verify --check-contents --repair`, perhaps this is the problem here too.
