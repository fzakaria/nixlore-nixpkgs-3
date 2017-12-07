From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: teamviewer: GUI doesn't detect the running daemon
Date: Thu, 07 Dec 2017 18:37:27 +0000
Message-ID: <31421.c350056027@nixpkgs.nixlore.dev>
In-Reply-To: <31421@nixpkgs.nixlore.dev>
References: <31421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31421#issuecomment-350056027
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@steveeJ can you try with version 12.0.90041 of TeamViewer ( https://dl.tvcdn.de/download/version_12x/teamviewer_12.0.90041_i386.deb ) ? If this version fixes the issue I will package it for backport in 17.09. If not I suggest to drop version 12 in favour of the newly released 13 branch.
