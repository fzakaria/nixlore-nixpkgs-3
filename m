From: "Kharacternyk" <Kharacternyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.xserver.xkbOptions doesn't take effect
Date: Fri, 29 Oct 2021 08:17:29 +0000
Message-ID: <18173.c954544735@nixpkgs.nixlore.dev>
In-Reply-To: <18173@nixpkgs.nixlore.dev>
References: <18173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18173#issuecomment-954544735
X-GitHub-Login: Kharacternyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't use Home Manager, so there must be something else. I haven't checked this since v20.09, though. I need to try removing `setxkbmap` from`displayManager.setupCommands` and see whether this is still reproducible.
