From: "chrissound" <chrissound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch produces warnings about systemd-udev-settle service
Date: Fri, 04 Jan 2019 18:14:14 +0000
Message-ID: <21954.c451523742@nixpkgs.nixlore.dev>
In-Reply-To: <21954@nixpkgs.nixlore.dev>
References: <21954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21954#issuecomment-451523742
X-GitHub-Login: chrissound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into this issue when  I didn't have the EFI boot partition mounted while rebuilding. I think I was starting up an old nixos configuration. Seems to work fine now.
