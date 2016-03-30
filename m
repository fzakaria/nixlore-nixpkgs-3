From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing service doesn't work with default settings
Date: Wed, 30 Mar 2016 22:36:40 +0000
Message-ID: <14304.c203669646@nixpkgs.nixlore.dev>
In-Reply-To: <14304@nixpkgs.nixlore.dev>
References: <14304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14304#issuecomment-203669646
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm thanks. I gave a look at `namecoind` and other services: when adding the user they specify a `config.ids.uids.<service>`; not sure what it is, is it necessary?
EDIT: found it in `nixos/modules/misc/ids.nix`
