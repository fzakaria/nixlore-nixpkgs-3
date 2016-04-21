From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: nixos: mkEnableOption on steroids for discoverable `man configuration.nix`
Date: Thu, 21 Apr 2016 22:25:37 +0000
Message-ID: <14860.c213141080@nixpkgs.nixlore.dev>
In-Reply-To: <14860@nixpkgs.nixlore.dev>
References: <14860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14860#issuecomment-213141080
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay then, type hackery it is.

"> I do not understand what `packages` is supposed to be used for."

Multiple possible options and/or `types.listOf types.path`. See e.g.
`fonts.fonts` example above, same should, imho, be done for xorg modules
and other similar stuff.

(bah, github mail reply cites broke)
