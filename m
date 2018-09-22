From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: Refactor so we can upgrade PHP per platform
Date: Sat, 22 Sep 2018 18:22:02 +0000
Message-ID: <47162.c423763515@nixpkgs.nixlore.dev>
In-Reply-To: <47162@nixpkgs.nixlore.dev>
References: <47162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47162#issuecomment-423763515
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47162&attempt_id=2c5bffd6-a9f2-4d18-a6be-3b7340918667)

Attempted: php71, php72

Partial log (click to expand)
```
/nix/store/wnrjhhzrywkfsvjdlxn7dyvvijh21apq-php-7.1.20/bin/php-config: interpreter directive changed from " /bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/wnrjhhzrywkfsvjdlxn7dyvvijh21apq-php-7.1.20/bin/phpize: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/wnrjhhzrywkfsvjdlxn7dyvvijh21apq-php-7.1.20/lib/build/config.guess: interpreter directive changed from " /bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/wnrjhhzrywkfsvjdlxn7dyvvijh21apq-php-7.1.20/lib/build/config.sub: interpreter directive changed from " /bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/wnrjhhzrywkfsvjdlxn7dyvvijh21apq-php-7.1.20/lib/build/shtool: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
moving /nix/store/wnrjhhzrywkfsvjdlxn7dyvvijh21apq-php-7.1.20/sbin/* to /nix/store/wnrjhhzrywkfsvjdlxn7dyvvijh21apq-php-7.1.20/bin
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/byxiw5r4w7ii1hd6s1s960z16jpiwj9v-php-7.1.20-dev
/nix/store/wnrjhhzrywkfsvjdlxn7dyvvijh21apq-php-7.1.20
/nix/store/xhyhlplvvr40iss1xqlhx3ly1i2ds7ax-php-7.2.8
```
