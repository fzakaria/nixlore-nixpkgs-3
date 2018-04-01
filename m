From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libidn: 1.33 -> 1.34
Date: Sun, 01 Apr 2018 09:12:53 +0000
Message-ID: <38290.c377773661@nixpkgs.nixlore.dev>
In-Reply-To: <38290@nixpkgs.nixlore.dev>
References: <38290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38290#issuecomment-377773661
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38290&attempt_id=04c9843e-f597-444d-ae7b-6e8968e16ec1)

Attempted: libidn

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/akjg0g2qgkvmhdxwafb1mibypy881v07-libidn-1.34-info
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/akjg0g2qgkvmhdxwafb1mibypy881v07-libidn-1.34-info
checking for references to /build in /nix/store/akjg0g2qgkvmhdxwafb1mibypy881v07-libidn-1.34-info...
shrinking RPATHs of ELF executables and libraries in /nix/store/j5n1gp5vq7z7iamnabn4np660b8k2fvf-libidn-1.34-devdoc
gzipping man pages under /nix/store/j5n1gp5vq7z7iamnabn4np660b8k2fvf-libidn-1.34-devdoc/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/j5n1gp5vq7z7iamnabn4np660b8k2fvf-libidn-1.34-devdoc
checking for references to /build in /nix/store/j5n1gp5vq7z7iamnabn4np660b8k2fvf-libidn-1.34-devdoc...
/nix/store/0i5mh79ayn9s5hzk33qc4r46iv6vq39b-libidn-1.34-bin
```
