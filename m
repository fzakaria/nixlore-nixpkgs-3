From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnutls: add SSL_CERT_FILE
Date: Wed, 17 Oct 2018 09:04:33 +0000
Message-ID: <48317.c430549476@nixpkgs.nixlore.dev>
In-Reply-To: <48317@nixpkgs.nixlore.dev>
References: <48317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48317#issuecomment-430549476
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48317&attempt_id=8e05aba7-d907-4df1-9f10-44755d9f3c94)

Attempted: gnutls

Partial log (click to expand)
```
gzipping man pages under /nix/store/5j7rlm3s0vkxy1gifvl8s3h5ik15plnk-gnutls-3.6.2-man/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/5j7rlm3s0vkxy1gifvl8s3h5ik15plnk-gnutls-3.6.2-man
checking for references to /build in /nix/store/5j7rlm3s0vkxy1gifvl8s3h5ik15plnk-gnutls-3.6.2-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/85g58j33sqh3wlhxqcghnir6kkvvzhdy-gnutls-3.6.2-devdoc
gzipping man pages under /nix/store/85g58j33sqh3wlhxqcghnir6kkvvzhdy-gnutls-3.6.2-devdoc/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/85g58j33sqh3wlhxqcghnir6kkvvzhdy-gnutls-3.6.2-devdoc
checking for references to /build in /nix/store/85g58j33sqh3wlhxqcghnir6kkvvzhdy-gnutls-3.6.2-devdoc...
/nix/store/kdv1v4jpjzjd5ydrndircq2s1dvmhfs8-gnutls-3.6.2-bin
```
