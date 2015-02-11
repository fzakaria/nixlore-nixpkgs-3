From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DNS fails during nixos-install in Virtualbox
Date: Wed, 11 Feb 2015 06:52:06 +0000
Message-ID: <6066.c73840464@nixpkgs.nixlore.dev>
In-Reply-To: <6066@nixpkgs.nixlore.dev>
References: <6066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6066#issuecomment-73840464
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, that might explain it. A couple of possible solutions:
- If you can set up nixpkgs somewhere (you don't need full nixos), then it's pretty easy to [build your own installation iso](https://nixos.org/nixos/manual/sec-building-cd.html).
- You might be able to just use the NixOS-14.12 iso and update nixpkgs after booting the installer
