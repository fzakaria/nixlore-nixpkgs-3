From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tinc -netdev systemd service can fail with ioctl(TUNSETIFF): Device or resource busy
Date: Mon, 03 Jul 2017 06:10:19 +0000
Message-ID: <27070.c312557374@nixpkgs.nixlore.dev>
In-Reply-To: <27070@nixpkgs.nixlore.dev>
References: <27070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27070#issuecomment-312557374
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can probably just drop `networking.interfaces` from the tinc service.
