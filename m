From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unstable channel hasn't updated in 2 weeks
Date: Tue, 29 Dec 2015 18:37:11 +0000
Message-ID: <11865.c167850067@nixpkgs.nixlore.dev>
In-Reply-To: <11865@nixpkgs.nixlore.dev>
References: <11865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11865#issuecomment-167850067
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg Eelco fixed that today (it was a Nix bug). I've fixed Chromium (hopefully, it did build locally).

What's left is:
- lvm test fails due to missing `/mnt` mount http://hydra.nixos.org/build/29615754/nixlog/2/raw
- firewall test fails to resolve DNS http://hydra.nixos.org/build/29614963/log/raw
