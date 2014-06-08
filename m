From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LUKS / LVM boot failure -- excess mounts?
Date: Sun, 08 Jun 2014 20:39:25 +0000
Message-ID: <2867.c45447867@nixpkgs.nixlore.dev>
In-Reply-To: <2867@nixpkgs.nixlore.dev>
References: <2867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2867#issuecomment-45447867
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman, with help from friendly folks on #nixos (thank you Fuuzetsu!) I've got my hands at a nixos-minimal-14.10pre44033.92b295a-x86_64-linux.iso (92b295a8421485a8aa1c3530c8f4857e489859c1), which, according to http://hydra.nixos.org/build/11261367 and github precedes f9c05a3bad62e0de653092ccc909870afcb126b5, which, in turn, precedes the potential culprit -- 19ce0416f10bbf878498e4347fd5c19e945d3d61.

The end result appears to be the same.
