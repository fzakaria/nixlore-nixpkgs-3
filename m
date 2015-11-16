From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemd 227 Failing to unmount during shutdown / reboot
Date: Mon, 16 Nov 2015 15:37:14 +0000
Message-ID: <11059.c157070993@nixpkgs.nixlore.dev>
In-Reply-To: <11059@nixpkgs.nixlore.dev>
References: <11059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11059#issuecomment-157070993
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try applying https://github.com/systemd/systemd/pull/1516
