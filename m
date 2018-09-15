From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [18.03] php: 5.6.37 -> 5.6.38, 7.0.31 -> 7.0.32
Date: Sat, 15 Sep 2018 20:16:24 +0000
Message-ID: <46717.c421628010@nixpkgs.nixlore.dev>
In-Reply-To: <46717@nixpkgs.nixlore.dev>
References: <46717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46717#issuecomment-421628010
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46717&attempt_id=810f6942-a428-44ee-976b-66d655e383f6)

Attempted: php56, php70

Partial log (click to expand)
```
/nix/store/3nlnzjf4nxcim9yfwf6n9xk830vhd8bj-php-7.0.32/lib/build/shtool: interpreter directive changed from "/bin/sh" to "/nix/store/lw7xaqhakk0i1c631m3cvac3x4lc5gr5-bash-4.4-p12/bin/sh"
/nix/store/3nlnzjf4nxcim9yfwf6n9xk830vhd8bj-php-7.0.32/lib/build/config.sub: interpreter directive changed from " /bin/sh" to "/nix/store/lw7xaqhakk0i1c631m3cvac3x4lc5gr5-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/3nlnzjf4nxcim9yfwf6n9xk830vhd8bj-php-7.0.32...
moving /nix/store/3nlnzjf4nxcim9yfwf6n9xk830vhd8bj-php-7.0.32/sbin/* to /nix/store/3nlnzjf4nxcim9yfwf6n9xk830vhd8bj-php-7.0.32/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/i2dipvqm6fh5giwzwdqy7qhb17y0yiyi-php-7.0.32-dev
strip is /nix/store/k8b9hqv58dd1z0j4ikak24ykndcm91s6-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/i2dipvqm6fh5giwzwdqy7qhb17y0yiyi-php-7.0.32-dev
checking for references to /build in /nix/store/i2dipvqm6fh5giwzwdqy7qhb17y0yiyi-php-7.0.32-dev...
/nix/store/ddczfzmpk52yhc2vlbx6ljzz1a3bcjmj-php-5.6.38
/nix/store/3nlnzjf4nxcim9yfwf6n9xk830vhd8bj-php-7.0.32
```
