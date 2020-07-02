From: "zeratax" <zeratax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mirage: init at 0.5.1
Date: Thu, 02 Jul 2020 19:06:24 +0000
Message-ID: <84150.c653174858@nixpkgs.nixlore.dev>
In-Reply-To: <84150@nixpkgs.nixlore.dev>
References: <84150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84150#issuecomment-653174858
X-GitHub-Login: zeratax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm very new to nix packaging so I'm sorry if these questions are stupid, but reading through the [mirage install manual](https://github.com/mirukana/mirage/blob/master/INSTALL.md#manual-installation) recommends:
- libjpeg-turbo
- zlib
- libtiff
- libwebp
- openjpeg2
- libmediainfo 

and the requirements.txt also includes pyfastcopy, for which no nix package exists yet afaik.
