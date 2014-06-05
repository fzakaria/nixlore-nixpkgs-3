From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mutable users issue
Date: Thu, 05 Jun 2014 00:00:34 +0000
Message-ID: <2821.c45167227@nixpkgs.nixlore.dev>
In-Reply-To: <2821@nixpkgs.nixlore.dev>
References: <2821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2821#issuecomment-45167227
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For 2. I mean that you let the system decide the **first time** nixos-rebuild switch is ran (even letting the system decide is probably not random). You get immutability afterwards and the process of overwriting the /etc/passwd upon boot starts working. There is predictable system state after this first run. I don't see how this is incompatible?
