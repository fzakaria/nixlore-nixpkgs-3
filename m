From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgcrypt: 1.8.2 -> 1.8.3
Date: Thu, 14 Jun 2018 21:05:50 +0000
Message-ID: <42044.c397438252@nixpkgs.nixlore.dev>
In-Reply-To: <42044@nixpkgs.nixlore.dev>
References: <42044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42044#issuecomment-397438252
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42044&attempt_id=b2759d52-f9ef-4e14-893d-fd05b509f954)

Attempted: libgcrypt

Partial log (click to expand)
```
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/passbhkkwn20vkfsr2b9g5ks4zdkwlp9-libgcrypt-1.8.3-dev/bin
patching script interpreter paths in /nix/store/passbhkkwn20vkfsr2b9g5ks4zdkwlp9-libgcrypt-1.8.3-dev
/nix/store/passbhkkwn20vkfsr2b9g5ks4zdkwlp9-libgcrypt-1.8.3-dev/bin/libgcrypt-config: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/passbhkkwn20vkfsr2b9g5ks4zdkwlp9-libgcrypt-1.8.3-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/051qrcbrg2kp8vvknll1hqz4ds2r4jnv-libgcrypt-1.8.3-info
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/051qrcbrg2kp8vvknll1hqz4ds2r4jnv-libgcrypt-1.8.3-info
checking for references to /build in /nix/store/051qrcbrg2kp8vvknll1hqz4ds2r4jnv-libgcrypt-1.8.3-info...
/nix/store/l8rkxbya80bcipvr7bww6db6ssci7dz6-libgcrypt-1.8.3
```
