From: "henrytill" <henrytill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Expose Linux kernel configuration in pure Nix
Date: Mon, 04 Jan 2016 20:48:53 +0000
Message-ID: <11994.c168802963@nixpkgs.nixlore.dev>
In-Reply-To: <11994@nixpkgs.nixlore.dev>
References: <11994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11994#issuecomment-168802963
X-GitHub-Login: henrytill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aszlig has done something like this [here](https://github.com/openlab-aux/vuizvui/blob/master/modules/user/aszlig/system/kernel.nix)

[Example config](https://github.com/openlab-aux/vuizvui/blob/master/machines/aszlig/dnyarri-kconf.nix), imported [here](https://github.com/openlab-aux/vuizvui/blob/master/machines/aszlig/dnyarri.nix#L70-L84)
