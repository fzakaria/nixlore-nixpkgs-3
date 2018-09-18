From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openxpki: fix build, use current python3Packages
Date: Tue, 18 Sep 2018 20:20:53 +0000
Message-ID: <46860.c422538507@nixpkgs.nixlore.dev>
In-Reply-To: <46860@nixpkgs.nixlore.dev>
References: <46860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46860#issuecomment-422538507
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46860&attempt_id=4753d9ea-e442-4416-bcb9-46ae14ba39a9)

Attempted: openxpki

Partial log (click to expand)
```
head: error writing 'standard output': Broken pipe
head: error writing 'standard output': Broken pipe
head: error writing 'standard output': Broken pipe
checking for references to /build in /nix/store/j9gcvalnpx5nx9bgv4l7jb9ay9klkz3q-perl5.28.0-openxpki-git20150807...
shrinking RPATHs of ELF executables and libraries in /nix/store/xy2nx05gmhxkp8vd2r450nc4apbpay2b-perl5.28.0-openxpki-git20150807-devdoc
gzipping man pages under /nix/store/xy2nx05gmhxkp8vd2r450nc4apbpay2b-perl5.28.0-openxpki-git20150807-devdoc/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/xy2nx05gmhxkp8vd2r450nc4apbpay2b-perl5.28.0-openxpki-git20150807-devdoc
checking for references to /build in /nix/store/xy2nx05gmhxkp8vd2r450nc4apbpay2b-perl5.28.0-openxpki-git20150807-devdoc...
/nix/store/j9gcvalnpx5nx9bgv4l7jb9ay9klkz3q-perl5.28.0-openxpki-git20150807
```
