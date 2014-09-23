From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using zsh as your default shell makes nix-shell have a strange prompt
Date: Tue, 23 Sep 2014 05:28:10 +0000
Message-ID: <4178.c56477724@nixpkgs.nixlore.dev>
In-Reply-To: <4178@nixpkgs.nixlore.dev>
References: <4178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4178#issuecomment-56477724
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is not necessary to specify `bash` in `systemPackages` at all, it comes with `stdenv`.
