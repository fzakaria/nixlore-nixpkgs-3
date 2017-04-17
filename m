From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `/etc` handling (`overlayfs`, with case study on a non-NixOS Nix-based system)
Date: Mon, 17 Apr 2017 17:58:05 +0000
Message-ID: <24967.c294543188@nixpkgs.nixlore.dev>
In-Reply-To: <24967@nixpkgs.nixlore.dev>
References: <24967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24967#issuecomment-294543188
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would expect that a majority of systems running NixOS have not-store-symlinks files in `/etc`. Namely, one of the following:

* `/etc/ssh/ssh_host_rsa_key`
* `/etc/machine-id`
* `/etc/resolv.conf`
* `/etc/passwd`
* `/etc/cups/`
