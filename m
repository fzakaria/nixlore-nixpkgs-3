From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNS3 GUI doesn't launch
Date: Wed, 26 Feb 2020 19:00:01 +0000
Message-ID: <81048.c591587036@nixpkgs.nixlore.dev>
In-Reply-To: <81048@nixpkgs.nixlore.dev>
References: <81048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81048#issuecomment-591587036
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@starcraft66 thanks for your report, this should be fixed once d0b3ab3b249fb62ee1997b34bbfd65600231769f is available in the stable-channel (tested it in a VM). 

In case you now get a segmentation fault instead you also have to install `qt5Full`.
