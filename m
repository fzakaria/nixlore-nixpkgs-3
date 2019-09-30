From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NVidia with GRUB/Luks
Date: Mon, 30 Sep 2019 14:09:07 +0000
Message-ID: <70050.c536578596@nixpkgs.nixlore.dev>
In-Reply-To: <70050@nixpkgs.nixlore.dev>
References: <70050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70050#issuecomment-536578596
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With 19.03, the recommended way you should be using NVIDIA is through Prime Sync. Or if you really want "offloading", get a bootable system by disabling the NVIDIA GPU first before hacking a Bumblebee approach. By 20.03, Prime Offloading should be in the stable nixpkgs tree.
