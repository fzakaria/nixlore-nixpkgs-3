From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RFC/RDY] flent: add manpage + init http-getter
Date: Thu, 08 Aug 2019 04:34:01 +0000
Message-ID: <41614.c519359169@nixpkgs.nixlore.dev>
In-Reply-To: <41614@nixpkgs.nixlore.dev>
References: <41614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41614#issuecomment-519359169
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mmlb I meant I was using flent in a nix-shell (equivalent to `python setup.py develop`).  So the executable is not wrapped (maybe there is some trick to wrap it).
I think we should add an extraLibs settings like in i3pystatus
https://github.com/NixOS/nixpkgs/blob/47b551c6a854a049045455f8ab1b8750e7b00625/pkgs/applications/window-managers/i3/pystatus.nix#L1 , default it to a full setting that people can override.
