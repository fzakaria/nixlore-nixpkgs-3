From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haproxy: 1.7.9 -> 1.8.4
Date: Sun, 04 Mar 2018 23:31:36 +0000
Message-ID: <36310.c370274825@nixpkgs.nixlore.dev>
In-Reply-To: <36310@nixpkgs.nixlore.dev>
References: <36310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36310#issuecomment-370274825
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36310&attempt_id=5e5d12f9-6c1f-4373-a49a-5fcc36a8e2f1)

Partial log (click to expand)
```
moving /nix/store/9rh0nlr9183ibpfhlzpjwqxw9a2q5gp5-haproxy-1.8.4/doc to /nix/store/9rh0nlr9183ibpfhlzpjwqxw9a2q5gp5-haproxy-1.8.4/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/9rh0nlr9183ibpfhlzpjwqxw9a2q5gp5-haproxy-1.8.4
shrinking /nix/store/9rh0nlr9183ibpfhlzpjwqxw9a2q5gp5-haproxy-1.8.4/sbin/haproxy
gzipping man pages under /nix/store/9rh0nlr9183ibpfhlzpjwqxw9a2q5gp5-haproxy-1.8.4/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9rh0nlr9183ibpfhlzpjwqxw9a2q5gp5-haproxy-1.8.4/sbin
patching script interpreter paths in /nix/store/9rh0nlr9183ibpfhlzpjwqxw9a2q5gp5-haproxy-1.8.4
checking for references to /build in /nix/store/9rh0nlr9183ibpfhlzpjwqxw9a2q5gp5-haproxy-1.8.4...
moving /nix/store/9rh0nlr9183ibpfhlzpjwqxw9a2q5gp5-haproxy-1.8.4/sbin/* to /nix/store/9rh0nlr9183ibpfhlzpjwqxw9a2q5gp5-haproxy-1.8.4/bin
/nix/store/9rh0nlr9183ibpfhlzpjwqxw9a2q5gp5-haproxy-1.8.4
```
