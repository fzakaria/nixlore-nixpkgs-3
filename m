From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openobex: 1.7.1 -> 1.7.2
Date: Wed, 28 Feb 2018 08:30:19 +0000
Message-ID: <35939.c369159029@nixpkgs.nixlore.dev>
In-Reply-To: <35939@nixpkgs.nixlore.dev>
References: <35939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35939#issuecomment-369159029
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35939&attempt_id=5c0ac2f1-58a3-42f8-a002-c34b3748b328)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/179l26h6rzhljj1fn5y7nx06w0a5pq0b-openobex-1.7.2
shrinking /nix/store/179l26h6rzhljj1fn5y7nx06w0a5pq0b-openobex-1.7.2/sbin/obex-check-device
shrinking /nix/store/179l26h6rzhljj1fn5y7nx06w0a5pq0b-openobex-1.7.2/lib/libopenobex.so.1.7.2
strip is /nix/store/viv0il4zpdqj4p7yamwbmn2k9pb8dcnv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/179l26h6rzhljj1fn5y7nx06w0a5pq0b-openobex-1.7.2/lib  /nix/store/179l26h6rzhljj1fn5y7nx06w0a5pq0b-openobex-1.7.2/bin  /nix/store/179l26h6rzhljj1fn5y7nx06w0a5pq0b-openobex-1.7.2/sbin
patching script interpreter paths in /nix/store/179l26h6rzhljj1fn5y7nx06w0a5pq0b-openobex-1.7.2
checking for references to /build in /nix/store/179l26h6rzhljj1fn5y7nx06w0a5pq0b-openobex-1.7.2...
moving /nix/store/179l26h6rzhljj1fn5y7nx06w0a5pq0b-openobex-1.7.2/sbin/* to /nix/store/179l26h6rzhljj1fn5y7nx06w0a5pq0b-openobex-1.7.2/bin
/nix/store/179l26h6rzhljj1fn5y7nx06w0a5pq0b-openobex-1.7.2
```
