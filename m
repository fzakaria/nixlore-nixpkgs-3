From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Calibre: Missing Qt plugin "headless"
Date: Thu, 04 Feb 2016 20:41:19 +0000
Message-ID: <12793.c180040600@nixpkgs.nixlore.dev>
In-Reply-To: <12793@nixpkgs.nixlore.dev>
References: <12793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12793#issuecomment-180040600
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is what i've seen used on another project to get the gui libs to load without X

https://github.com/taktoa/pianoman/blob/master/headless-teamspeak/qt5.nix#L52

that then allows loading the full teamspeak gui, without any X server
