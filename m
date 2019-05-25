From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot respond to prompt in stage1
Date: Sat, 25 May 2019 15:51:55 +0000
Message-ID: <62049.c495928486@nixpkgs.nixlore.dev>
In-Reply-To: <62049@nixpkgs.nixlore.dev>
References: <62049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62049#issuecomment-495928486
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was advised boot.debug1 on irc once but try with boot.debug1devices (https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/stage-1-init.sh#L158), it will load more modules including the keyboard driver I think. At least it worked in my case.
