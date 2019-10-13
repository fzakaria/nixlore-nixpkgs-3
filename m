From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Switching to 19.09 produces unpredictable interface names
Date: Sun, 13 Oct 2019 13:02:39 +0000
Message-ID: <71082.c541416690@nixpkgs.nixlore.dev>
In-Reply-To: <71082@nixpkgs.nixlore.dev>
References: <71082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71082#issuecomment-541416690
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might not be related at all, but I'd personally recommend against using `nixos-rebuild switch` for large OS changes &ndash; in favor of `nixos-rebuild boot` (and reboot).  My experience is that it's significantly more difficult to apply large OS changes on a running system (and thus more buggy), and in any case I want to update the kernel from time to time :-)
