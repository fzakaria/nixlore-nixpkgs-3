From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: Get rid off `crossAttrs`, and `makeStdenvCross`
Date: Wed, 25 Jul 2018 00:14:31 +0000
Message-ID: <44068.c407592083@nixpkgs.nixlore.dev>
In-Reply-To: <44068@nixpkgs.nixlore.dev>
References: <44068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44068#issuecomment-407592083
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44068&attempt_id=c8723504-c9c0-406c-9105-2be1098760c2)

Attempted: elfutils, flex, stdenv

Partial log (click to expand)
```
these paths will be fetched (0.61 MiB download, 3.73 MiB unpacked):
  /nix/store/3s5cz91sbj680w5379cy1y5sj3i45aj6-elfutils-0.173
copying path '/nix/store/3s5cz91sbj680w5379cy1y5sj3i45aj6-elfutils-0.173' from 'https://cache.nixos.org'...
/nix/store/3s5cz91sbj680w5379cy1y5sj3i45aj6-elfutils-0.173
/nix/store/kmmilq8nrd39d43r07n8xqyh05b882k8-flex-2.6.4
/nix/store/033cjd9dvwflpbsdzcv7vg3n4z2578n0-stdenv-linux
```
