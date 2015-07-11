From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtox on master missing 99% of in-application icons
Date: Sat, 11 Jul 2015 06:13:21 +0000
Message-ID: <8648.c120581657@nixpkgs.nixlore.dev>
In-Reply-To: <8648@nixpkgs.nixlore.dev>
References: <8648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8648#issuecomment-120581657
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel: that's a mistake, I believe: I see no `kde4.qtox`, just plain `qtox` attribute which depends on qt5 (and not qt4). EDIT: similarly, cantata only depends on qt5 by default.
