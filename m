From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] midori: build with webkit2 to support GTK+2 plugins
Date: Thu, 26 Dec 2013 17:03:21 +0000
Message-ID: <1412.c31227491@nixpkgs.nixlore.dev>
In-Reply-To: <1412@nixpkgs.nixlore.dev>
References: <1412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1412#issuecomment-31227491
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, no, it did crash... I forgot to clean my `XDG_DATA_DIRS` containing `~/.nix-profile/...`.
