From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can one control the encoding used by writeText ?
Date: Tue, 08 May 2018 10:21:24 +0000
Message-ID: <39847.c387356706@nixpkgs.nixlore.dev>
In-Reply-To: <39847@nixpkgs.nixlore.dev>
References: <39847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39847#issuecomment-387356706
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if that's a home-manager problem then @rycee. When I open the module that generates the alot.config in vim, it says
`fileencoding=utf-8 `
but after home-manager switch I get
```
file $(readlink -f ~/.config/alot/config)                                                                                                                                                                                                                  ~/dotfiles
/nix/store/wz3gl125hjamfnj9bjj2mgsl4kbnxvsc-alot.conf: ASCII text
```
