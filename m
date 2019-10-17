From: "hexop" <hexop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: raspberry pi doesn't boot without monitor attached
Date: Thu, 17 Oct 2019 18:53:20 +0000
Message-ID: <70230.c543313108@nixpkgs.nixlore.dev>
In-Reply-To: <70230@nixpkgs.nixlore.dev>
References: <70230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70230#issuecomment-543313108
X-GitHub-Login: hexop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What happens if you write `/boot/config.txt` manually, @hexop ?
> 
> I've found that `firmwareConfig` appears to be broken in 19.09 (see #67792 ).

Well I've tried creating `/boot/config.txt` manually, and it still doesn't work. I've also tried removing the `boot.loader.raspberryPi.firmwareConfig` from `configuration.nix` but it still doesn't work.
Right now I have plugged an HDMI-to-VGA converter in the HDMI port and it powers on, without the need for a real monitor.
