From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error enabling libvirtd
Date: Sat, 10 Dec 2016 15:06:55 +0000
Message-ID: <21011.c266214729@nixpkgs.nixlore.dev>
In-Reply-To: <21011@nixpkgs.nixlore.dev>
References: <21011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21011#issuecomment-266214729
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You see, I'm using nixos-16.09 channel and have libvirtd working. So we have to find out the difference.

Can you install xen only? (`nix-env -iA nixos.xen_4_5` or `nix-env -f '<nixpkgs>' -iA xen_4_5`) and post your log? My system builds `/nix/store/h901aghgs2apzg63bj1yzpff1y9dapc6-xen-4.5.5` which corresponds to https://hydra.nixos.org/build/44604698
