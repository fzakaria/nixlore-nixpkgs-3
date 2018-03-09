From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gettext: 0.19.8 -> 0.19.8.1
Date: Fri, 09 Mar 2018 18:31:03 +0000
Message-ID: <36530.c371904535@nixpkgs.nixlore.dev>
In-Reply-To: <36530@nixpkgs.nixlore.dev>
References: <36530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36530#issuecomment-371904535
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36530&attempt_id=2f19fcf3-42e5-4fa4-a324-0a73a705367d)

Partial log (click to expand)
```
/nix/store/rqxx6hzxgmh3rlwdm1mmpjym2l81735m-gettext-0.19.8.1-doc/share/doc/gettext/examples/hello-c-gnome/autoclean.sh: interpreter directive changed from "/bin/sh" to "/nix/store/y0rmqsq83q9723swmkd7ywxjqahk1swx-bash-4.4-p12/bin/sh"
/nix/store/rqxx6hzxgmh3rlwdm1mmpjym2l81735m-gettext-0.19.8.1-doc/share/doc/gettext/examples/hello-c-gnome/autogen.sh: interpreter directive changed from "/bin/sh" to "/nix/store/y0rmqsq83q9723swmkd7ywxjqahk1swx-bash-4.4-p12/bin/sh"
/nix/store/rqxx6hzxgmh3rlwdm1mmpjym2l81735m-gettext-0.19.8.1-doc/share/doc/gettext/examples/hello-c/autoclean.sh: interpreter directive changed from "/bin/sh" to "/nix/store/y0rmqsq83q9723swmkd7ywxjqahk1swx-bash-4.4-p12/bin/sh"
/nix/store/rqxx6hzxgmh3rlwdm1mmpjym2l81735m-gettext-0.19.8.1-doc/share/doc/gettext/examples/hello-c/autogen.sh: interpreter directive changed from "/bin/sh" to "/nix/store/y0rmqsq83q9723swmkd7ywxjqahk1swx-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/rqxx6hzxgmh3rlwdm1mmpjym2l81735m-gettext-0.19.8.1-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/lw25wjs0dx5809phii2k8k3ikbyyxw3j-gettext-0.19.8.1-info
strip is /nix/store/5r0xc4d3c5kc0jjnxf3yhhm4vxi2bv7b-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/lw25wjs0dx5809phii2k8k3ikbyyxw3j-gettext-0.19.8.1-info
checking for references to /build in /nix/store/lw25wjs0dx5809phii2k8k3ikbyyxw3j-gettext-0.19.8.1-info...
/nix/store/80bhx071r5qahbi589vl5w9cb6knr67s-gettext-0.19.8.1
```
