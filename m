From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] qbittorrent: 4.1.0 -> 4.1.1
Date: Thu, 31 May 2018 09:06:53 +0000
Message-ID: <41252.c393465968@nixpkgs.nixlore.dev>
In-Reply-To: <41252@nixpkgs.nixlore.dev>
References: <41252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41252#issuecomment-393465968
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41252&attempt_id=4146a514-bf04-4d16-80f8-76dd1135a03c)

Attempted: qbittorrent

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dywlskjx3rfqr03iffcia7mgn52lc14a-qbittorrent-4.1.1
shrinking /nix/store/dywlskjx3rfqr03iffcia7mgn52lc14a-qbittorrent-4.1.1/bin/qbittorrent
gzipping man pages under /nix/store/dywlskjx3rfqr03iffcia7mgn52lc14a-qbittorrent-4.1.1/share/man/
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dywlskjx3rfqr03iffcia7mgn52lc14a-qbittorrent-4.1.1/bin
patching script interpreter paths in /nix/store/dywlskjx3rfqr03iffcia7mgn52lc14a-qbittorrent-4.1.1
checking for references to /build in /nix/store/dywlskjx3rfqr03iffcia7mgn52lc14a-qbittorrent-4.1.1...
postPatchMkspecs
/nix/store/dywlskjx3rfqr03iffcia7mgn52lc14a-qbittorrent-4.1.1
```
