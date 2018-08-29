From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [staging]: texlive: 2017 -> 2018
Date: Wed, 29 Aug 2018 09:58:29 +0000
Message-ID: <45432.c416896825@nixpkgs.nixlore.dev>
In-Reply-To: <45432@nixpkgs.nixlore.dev>
References: <45432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45432#issuecomment-416896825
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45432&attempt_id=b0b4ceb3-1985-4dff-a0a5-6c72f98aa90b)

Attempted: texlive.bin.core

Partial log (click to expand)
```
/nix/store/mb3400d3iqiajha17lixzv0hb0rnaih3-texlive-bin-2018/bin/ceflatex: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/mb3400d3iqiajha17lixzv0hb0rnaih3-texlive-bin-2018/bin/cef5latex: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/mb3400d3iqiajha17lixzv0hb0rnaih3-texlive-bin-2018/bin/cefpdflatex: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/mb3400d3iqiajha17lixzv0hb0rnaih3-texlive-bin-2018/bin/tpic2pdftex: interpreter directive changed from "/bin/sh -" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh -"
checking for references to /build in /nix/store/mb3400d3iqiajha17lixzv0hb0rnaih3-texlive-bin-2018...
shrinking RPATHs of ELF executables and libraries in /nix/store/vdnpkvif9c0snpwzyr2rq4w8jc96zfxn-texlive-bin-2018-doc
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/vdnpkvif9c0snpwzyr2rq4w8jc96zfxn-texlive-bin-2018-doc
checking for references to /build in /nix/store/vdnpkvif9c0snpwzyr2rq4w8jc96zfxn-texlive-bin-2018-doc...
/nix/store/mb3400d3iqiajha17lixzv0hb0rnaih3-texlive-bin-2018
```
