From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: Add option to save passphrases.
Date: Mon, 08 Jul 2019 16:28:20 +0000
Message-ID: <64374.c509296904@nixpkgs.nixlore.dev>
In-Reply-To: <64374@nixpkgs.nixlore.dev>
References: <64374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64374#issuecomment-509296904
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> another option would be to have a regular keyfile on the encrypted rootfs, and then always use that to open the 2nd luks device

This is true but I'm not fond of keeping encryption keys on the disk and it's also manual work.
