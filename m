From: "vrthra" <vrthra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS-16.03 under virtualbox: xorg: no screens found
Date: Fri, 08 Jul 2016 01:36:18 +0000
Message-ID: <16641.c231254549@nixpkgs.nixlore.dev>
In-Reply-To: <16641@nixpkgs.nixlore.dev>
References: <16641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16641#issuecomment-231254549
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, setting `virtualisation.virtualbox.guest.enable=false` and running `nixos-rebuild switch` did not fix the issue. Running `16.03.1028.0546a4a (Emu)` on VirtualBox `5.0.20-4.4.14`. The vboxmouse.so is entirely absent.
