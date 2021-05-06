From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/loolwsd: init - LibreOffice/Collabora Online
Date: Thu, 06 May 2021 15:50:31 +0000
Message-ID: <77383.c833632035@nixpkgs.nixlore.dev>
In-Reply-To: <77383@nixpkgs.nixlore.dev>
References: <77383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77383#issuecomment-833632035
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe I'm using an older commit:
`a1cbe120c84d6b8125f889cef3713e2dd1762c14`
But I'm not entirely sure because I just copied the files to my server's flake.

This is the module I'm using: https://gitlab.com/coffeetablebrothers/myrdd/-/blob/master/modules/loolwsd.nix
And in the same repo I coped over the libreoffice-online package into the `pkgs` folder.
