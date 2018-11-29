From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent: 4.1.3 -> 4.1.4
Date: Thu, 29 Nov 2018 20:05:30 +0000
Message-ID: <51242.c442974672@nixpkgs.nixlore.dev>
In-Reply-To: <51242@nixpkgs.nixlore.dev>
References: <51242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51242#issuecomment-442974672
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51242&attempt_id=a58527e6-6568-4471-9184-ac115f2b48fe)

Attempted: qbittorrent

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gmw1il5scv5a0mqylsjajwi5psyz6qjq-qbittorrent-4.1.4
shrinking /nix/store/gmw1il5scv5a0mqylsjajwi5psyz6qjq-qbittorrent-4.1.4/bin/qbittorrent
gzipping man pages under /nix/store/gmw1il5scv5a0mqylsjajwi5psyz6qjq-qbittorrent-4.1.4/share/man/
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gmw1il5scv5a0mqylsjajwi5psyz6qjq-qbittorrent-4.1.4/bin
patching script interpreter paths in /nix/store/gmw1il5scv5a0mqylsjajwi5psyz6qjq-qbittorrent-4.1.4
checking for references to /build in /nix/store/gmw1il5scv5a0mqylsjajwi5psyz6qjq-qbittorrent-4.1.4...
postPatchMkspecs
/nix/store/gmw1il5scv5a0mqylsjajwi5psyz6qjq-qbittorrent-4.1.4
```
