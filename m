From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [staging]: texlive: 2017 -> 2018
Date: Mon, 27 Aug 2018 13:34:31 +0000
Message-ID: <45432.c416228348@nixpkgs.nixlore.dev>
In-Reply-To: <45432@nixpkgs.nixlore.dev>
References: <45432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45432#issuecomment-416228348
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45432&attempt_id=c3c338bf-04fe-4c20-aa6b-f7a030e2f604)

Attempted: texlive.bin.core

Partial log (click to expand)
```
/nix/store/9v62s2yag56wdznq4cb5gk84ccnjkg96-texlive-bin-2018/bin/cef5latex: interpreter directive changed from " /bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/9v62s2yag56wdznq4cb5gk84ccnjkg96-texlive-bin-2018/bin/bg5pdflatex: interpreter directive changed from " /bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/9v62s2yag56wdznq4cb5gk84ccnjkg96-texlive-bin-2018/bin/cefspdflatex: interpreter directive changed from " /bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/9v62s2yag56wdznq4cb5gk84ccnjkg96-texlive-bin-2018/bin/sjislatex: interpreter directive changed from " /bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/9v62s2yag56wdznq4cb5gk84ccnjkg96-texlive-bin-2018/bin/mkocp: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/9v62s2yag56wdznq4cb5gk84ccnjkg96-texlive-bin-2018/bin/tpic2pdftex: interpreter directive changed from "/bin/sh -" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh -"
/nix/store/9v62s2yag56wdznq4cb5gk84ccnjkg96-texlive-bin-2018/bin/mktextfm: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/lacyaxy0wqwi32zwg2ng6w13igs6r7p9-texlive-bin-2018-doc
/nix/store/9v62s2yag56wdznq4cb5gk84ccnjkg96-texlive-bin-2018
```
