From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] installer: simple PXE bootable NixOS installer
Date: Wed, 20 Apr 2016 03:39:58 +0000
Message-ID: <14740.c212239695@nixpkgs.nixlore.dev>
In-Reply-To: <14740@nixpkgs.nixlore.dev>
References: <14740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14740#issuecomment-212239695
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gist.github.com/cleverca22/6077ceaeaaa93470ff1810499c534dc7

in the case where the end-user controls the dhcp server, you also have this config as an option

this tells the firmware on the computer to boot iPXE from a tftp server, and then tells iPXE server to load a given script over http
