From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Owncloudclient build is failing on 16.03
Date: Sun, 17 Jul 2016 15:03:56 +0000
Message-ID: <17016.c233186289@nixpkgs.nixlore.dev>
In-Reply-To: <17016@nixpkgs.nixlore.dev>
References: <17016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17016#issuecomment-233186289
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The cc wrapper script could be extended to filter out -Werror.

Adding more of such magic might be confusing, and we would have to ensure this does _not_ happen outside "standard nixpkgs builds", e.g. when run by user by hand or in a nix-shell.
