From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zswap: loading modules to late
Date: Sun, 12 Aug 2018 20:42:06 +0000
Message-ID: <44901.c412370377@nixpkgs.nixlore.dev>
In-Reply-To: <44901@nixpkgs.nixlore.dev>
References: <44901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44901#issuecomment-412370377
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg This seems to work on other distros ([ubuntu](https://askubuntu.com/questions/877178/enabling-lz4-compression-in-zswap-ie-making-zswap-more-efficient),[arch](https://wiki.archlinux.org/index.php/Zswap#Compression_algorithm)). That's why i believe our boot-up has some ordering issue that will pop up every now and then. i could just override my kernel config, if I was sure that (early) loading of kernel modules works exactly the same as everywhere else. Maybe i'll install arch next to nixos, to test this myself.
