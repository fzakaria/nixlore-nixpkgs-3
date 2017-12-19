From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: solvespace release-17.09
Date: Tue, 19 Dec 2017 20:01:01 +0000
Message-ID: <32819.c352870223@nixpkgs.nixlore.dev>
In-Reply-To: <32819@nixpkgs.nixlore.dev>
References: <32819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32819#issuecomment-352870223
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built the VM using `nixos-rebuild build-vm -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/af7e47921c481c3b1677e6b25755760a8ff9c411.tar.gz -I nixos-config=slvspac.nix` so it definitely is 17.09:

![screenshot from 2017-12-19 20-57-29](https://user-images.githubusercontent.com/705123/34176160-425bf6e8-e4ff-11e7-8db0-1bee978983df.png)

I am not familiar with the VirtualBox image, perhaps you need to update the system with `sudo nix-channel -u && sudo nix-env -u`.
