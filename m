From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nspr: 4.18 -> 4.19
Date: Sat, 31 Mar 2018 09:54:37 +0000
Message-ID: <38199.c377681300@nixpkgs.nixlore.dev>
In-Reply-To: <38199@nixpkgs.nixlore.dev>
References: <38199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38199#issuecomment-377681300
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38199&attempt_id=b1caa9f7-d7bd-4c0a-9159-6ac1416792e9)

Attempted: nspr

Partial log (click to expand)
```
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/0gx5qa3iipnwiyaixnqgd4lljy70gqx8-nspr-4.19/lib
patching script interpreter paths in /nix/store/0gx5qa3iipnwiyaixnqgd4lljy70gqx8-nspr-4.19
checking for references to /tmp/nix-build-nspr-4.19.drv-0 in /nix/store/0gx5qa3iipnwiyaixnqgd4lljy70gqx8-nspr-4.19...
shrinking RPATHs of ELF executables and libraries in /nix/store/82kpspn707iv4gbq9mpvmqd2igymylkw-nspr-4.19-dev
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/82kpspn707iv4gbq9mpvmqd2igymylkw-nspr-4.19-dev/lib  /nix/store/82kpspn707iv4gbq9mpvmqd2igymylkw-nspr-4.19-dev/bin
patching script interpreter paths in /nix/store/82kpspn707iv4gbq9mpvmqd2igymylkw-nspr-4.19-dev
/nix/store/82kpspn707iv4gbq9mpvmqd2igymylkw-nspr-4.19-dev/bin/nspr-config: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /tmp/nix-build-nspr-4.19.drv-0 in /nix/store/82kpspn707iv4gbq9mpvmqd2igymylkw-nspr-4.19-dev...
```
