From: "StefanSchroeder" <StefanSchroeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive add custom .sty file
Date: Fri, 07 Jun 2024 07:27:33 +0000
Message-ID: <11893.c2154254536@nixpkgs.nixlore.dev>
In-Reply-To: <11893@nixpkgs.nixlore.dev>
References: <11893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11893#issuecomment-2154254536
X-GitHub-Login: StefanSchroeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @StefanSchroeder is this still maintained and usable ?

Nixos 24.05 has seen some major refurbishment of the Texlive infrastucture. I haven't looked at this yet. The major change seems to be the breakup of the texlive behemoth package into smaller packages (one per CTAN pacakge?) I have to look into it.
