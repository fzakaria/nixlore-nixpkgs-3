From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RFC] pythonPackages.libnl: init+bump at 3.4.0
Date: Mon, 21 May 2018 11:53:44 +0000
Message-ID: <40470.c390633123@nixpkgs.nixlore.dev>
In-Reply-To: <40470@nixpkgs.nixlore.dev>
References: <40470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40470#issuecomment-390633123
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40470&attempt_id=deafa3b7-7e2d-4e06-a6ed-7561d74c690f)

Attempted: libnl

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/xa4d4dirgbrsj84lzdiwlv8rwzl6zkvw-libnl-3.4.0/lib
patching script interpreter paths in /nix/store/xa4d4dirgbrsj84lzdiwlv8rwzl6zkvw-libnl-3.4.0
checking for references to /build in /nix/store/xa4d4dirgbrsj84lzdiwlv8rwzl6zkvw-libnl-3.4.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/452crwdd7pcxw40vafhbk7gflnvzl872-libnl-3.4.0-man
gzipping man pages under /nix/store/452crwdd7pcxw40vafhbk7gflnvzl872-libnl-3.4.0-man/share/man/
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/452crwdd7pcxw40vafhbk7gflnvzl872-libnl-3.4.0-man
checking for references to /build in /nix/store/452crwdd7pcxw40vafhbk7gflnvzl872-libnl-3.4.0-man...
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
/nix/store/306ji4as6nj66szw3zkqwq69f7z8gavb-libnl-3.4.0-bin
```
