From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-instantiate output toys with neomake output parsing
Date: Mon, 19 Mar 2018 05:45:50 +0000
Message-ID: <37114.c374107430@nixpkgs.nixlore.dev>
In-Reply-To: <37114@nixpkgs.nixlore.dev>
References: <37114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37114#issuecomment-374107430
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for fixing this. I noticed the same behavior when doing `nix search toto | less` with nix2_.0pre5968_ac6c0b773 (aka characters appear in less output, for now I aliased less=less -R)
