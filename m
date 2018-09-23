From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/containers-restart_networking: disable on Hydra
Date: Sun, 23 Sep 2018 08:44:02 +0000
Message-ID: <47183.c423801111@nixpkgs.nixlore.dev>
In-Reply-To: <47183@nixpkgs.nixlore.dev>
References: <47183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47183#issuecomment-423801111
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FWIW I think this is a real bug where the subsequent reconfigs lose the br0

I agree. I don't think it's a problem with the test. But still no point running it on Hydra while we know it fails...
