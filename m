From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librdf_rasqal: 0.9.32 -> 0.9.33
Date: Sun, 18 Mar 2018 18:02:01 +0000
Message-ID: <37336.c374024323@nixpkgs.nixlore.dev>
In-Reply-To: <37336@nixpkgs.nixlore.dev>
References: <37336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37336#issuecomment-374024323
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37336&attempt_id=7ffc05e1-9050-44d0-a1dd-36d826bdc4ad)

Attempted: librdf_rasqal

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/qyajf1sa0m8zqfhbd6nndcfd4dfmz6j2-rasqal-0.9.33
shrinking /nix/store/qyajf1sa0m8zqfhbd6nndcfd4dfmz6j2-rasqal-0.9.33/lib/librasqal.so.3.0.0
shrinking /nix/store/qyajf1sa0m8zqfhbd6nndcfd4dfmz6j2-rasqal-0.9.33/bin/roqet
gzipping man pages under /nix/store/qyajf1sa0m8zqfhbd6nndcfd4dfmz6j2-rasqal-0.9.33/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/qyajf1sa0m8zqfhbd6nndcfd4dfmz6j2-rasqal-0.9.33/lib  /nix/store/qyajf1sa0m8zqfhbd6nndcfd4dfmz6j2-rasqal-0.9.33/bin
patching script interpreter paths in /nix/store/qyajf1sa0m8zqfhbd6nndcfd4dfmz6j2-rasqal-0.9.33
/nix/store/qyajf1sa0m8zqfhbd6nndcfd4dfmz6j2-rasqal-0.9.33/bin/rasqal-config: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/qyajf1sa0m8zqfhbd6nndcfd4dfmz6j2-rasqal-0.9.33...
/nix/store/qyajf1sa0m8zqfhbd6nndcfd4dfmz6j2-rasqal-0.9.33
```
