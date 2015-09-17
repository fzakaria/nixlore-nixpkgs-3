From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 15.09 UEFI install fails to boot with Nvidia (nouveau)
Date: Thu, 17 Sep 2015 17:15:19 +0000
Message-ID: <9893.c141155695@nixpkgs.nixlore.dev>
In-Reply-To: <9893@nixpkgs.nixlore.dev>
References: <9893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9893#issuecomment-141155695
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat the order you refer to is the one specified in here, right?
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/xserver.nix

But I hadn't enabled X yet, and therefore that expression isn't taken into account. I believe that because of that, nouveau is still loaded automatically on machines which haven't enabled `xserver`.
I had X still disabled,
