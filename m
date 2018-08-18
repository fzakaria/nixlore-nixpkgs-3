From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php71: 7.1.20 -> 7.1.21 [stable backport]
Date: Sat, 18 Aug 2018 10:27:28 +0000
Message-ID: <45297.c414048256@nixpkgs.nixlore.dev>
In-Reply-To: <45297@nixpkgs.nixlore.dev>
References: <45297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45297#issuecomment-414048256
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45297&attempt_id=a3275e1e-a12c-472c-8adf-c62ab4be876b)

Attempted: php71

Partial log (click to expand)
```
/nix/store/12vf942iiql7j7spjff4ffsrqwc8nmg8-php-7.1.21/bin/pear: interpreter directive changed from "/bin/sh" to "/nix/store/lw7xaqhakk0i1c631m3cvac3x4lc5gr5-bash-4.4-p12/bin/sh"
/nix/store/12vf942iiql7j7spjff4ffsrqwc8nmg8-php-7.1.21/bin/phpize: interpreter directive changed from "/bin/sh" to "/nix/store/lw7xaqhakk0i1c631m3cvac3x4lc5gr5-bash-4.4-p12/bin/sh"
/nix/store/12vf942iiql7j7spjff4ffsrqwc8nmg8-php-7.1.21/bin/php-config: interpreter directive changed from " /bin/sh" to "/nix/store/lw7xaqhakk0i1c631m3cvac3x4lc5gr5-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/12vf942iiql7j7spjff4ffsrqwc8nmg8-php-7.1.21...
moving /nix/store/12vf942iiql7j7spjff4ffsrqwc8nmg8-php-7.1.21/sbin/* to /nix/store/12vf942iiql7j7spjff4ffsrqwc8nmg8-php-7.1.21/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/indynpjn3kdicr4x9kw2ik6xm5gh9myv-php-7.1.21-dev
strip is /nix/store/k8b9hqv58dd1z0j4ikak24ykndcm91s6-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/indynpjn3kdicr4x9kw2ik6xm5gh9myv-php-7.1.21-dev
checking for references to /build in /nix/store/indynpjn3kdicr4x9kw2ik6xm5gh9myv-php-7.1.21-dev...
/nix/store/12vf942iiql7j7spjff4ffsrqwc8nmg8-php-7.1.21
```
