From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Strange issue with multiple outputs on gfortran (and maybe others?) in Darwin
Date: Tue, 06 Jun 2017 18:18:02 +0000
Message-ID: <24197.c306573006@nixpkgs.nixlore.dev>
In-Reply-To: <24197@nixpkgs.nixlore.dev>
References: <24197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24197#issuecomment-306573006
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few weeks ago some gfortran linking problems started popping up, which broke packages depending on gfortran, that I'm maintaining. Not sure how to debug the gfortran problems however, since there are no logs on hydra: https://hydra.nixos.org/build/53939465#nix-error
