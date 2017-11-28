From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot compile gnutls (ftp problem)
Date: Tue, 28 Nov 2017 19:07:03 +0000
Message-ID: <32147.c347630177@nixpkgs.nixlore.dev>
In-Reply-To: <32147@nixpkgs.nixlore.dev>
References: <32147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32147#issuecomment-347630177
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a quick workaround, run
```
nix-prefetch-url http://www.gnupg.org/ftp/gcrypt/gnutls/v3.5/gnutls-3.5.15.tar.xz
```
and then resume whatever nix operations you wanted.
