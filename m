From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fixes grub1 installer tests
Date: Mon, 17 Sep 2018 04:45:10 +0000
Message-ID: <46769.c421889439@nixpkgs.nixlore.dev>
In-Reply-To: <46769@nixpkgs.nixlore.dev>
References: <46769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46769#issuecomment-421889439
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46769&attempt_id=06d4cd31-a717-49e2-a9b9-12bd2ef4ca2f)

Attempted: grub

Partial log (click to expand)
```
copying path '/nix/store/vg6nrfdzdkzlcya6j0s0nsa3f3la4vh2-texinfo-6.5' from 'https://cache.nixos.org'...
copying path '/nix/store/6w3mwdy2ls9akyzad2k3c499d482w5hv-openssl-1.0.2p-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/g0r4ap53f8wrggm3qz2mlcayz84lpz8x-curl-7.61.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/pnibzawxn2bv6c3brnvs67pbff3fhdad-binutils-wrapper-2.30' from 'https://cache.nixos.org'...
copying path '/nix/store/jx05xvfdzd0mkrc6lvwbc0qbxpmhgyma-gcc-wrapper-7.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/a5vsizg0wmk5iygz0yi0hd9g9scvk0mv-gcc-wrapper-6.4.0' from 'https://cache.nixos.org'...
copying path '/nix/store/959qszg1mwfrlvrvzjg53zaz56iyq8s3-libtool-2.4.6' from 'https://cache.nixos.org'...
copying path '/nix/store/5bd9r11dj22g75ajn4dqaz0sfb7k19g6-stdenv-linux' from 'https://cache.nixos.org'...
building '/nix/store/562f42ly42rbvi1zyxacq4zp0l2k7hhh-stdenv-linux.drv'...
error: a 'i686-linux' is required to build '/nix/store/ay1x8zf0myhpk63jh41x3fird33msiaa-patchutils-0.3.3.drv', but I am a 'aarch64-linux'
```
