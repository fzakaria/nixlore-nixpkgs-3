From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: EFI installation using rEFInd
Date: Mon, 11 Mar 2024 12:56:36 +0000
Message-ID: <28642.c1988380200@nixpkgs.nixlore.dev>
In-Reply-To: <28642@nixpkgs.nixlore.dev>
References: <28642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28642#issuecomment-1988380200
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It also really needs a module to support the kernel command line specified in the system config. It could be worked around by UKI (I made a simple module creating UKIs for myself) but then each generation gets its own UKI and the spare space on /boot disappears really fast.

Would also be nice to have NixOS icon on NixOS entries :)
