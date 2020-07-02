From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mirage: init at 0.5.1
Date: Thu, 02 Jul 2020 19:09:31 +0000
Message-ID: <84150.c653176124@nixpkgs.nixlore.dev>
In-Reply-To: <84150@nixpkgs.nixlore.dev>
References: <84150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84150#issuecomment-653176124
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm very new to nix packaging so I'm sorry if these questions are stupid, but reading through the [mirage install manual](https://github.com/mirukana/mirage/blob/master/INSTALL.md#manual-installation) recommends:
> 
>     * libjpeg-turbo
> 
>     * zlib
> 
>     * libtiff
> 
>     * libwebp
> 
>     * openjpeg2
> 
>     * libmediainfo
> 
> 
> and the requirements.txt also includes pyfastcopy, for which no nix package exists yet afaik.

not everything is a hard requirement, and in this particular case, these dependencies are meant for the pillow package to work correctly, and that is handled by the pillow python package https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/pillow/default.nix
