From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] browsh: init at 1.4.10
Date: Tue, 31 Jul 2018 10:04:48 +0000
Message-ID: <44251.c409167282@nixpkgs.nixlore.dev>
In-Reply-To: <44251@nixpkgs.nixlore.dev>
References: <44251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44251#issuecomment-409167282
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44251&attempt_id=e856cb51-b24d-4316-943b-4dd5bacdcd3f)

Attempted: browsh

Partial log (click to expand)
```
browsh/interfacer/src
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pbfi0wfcyxxsnbwgbqh293y73sbkbygh-browsh-1.4.10-bin
shrinking /nix/store/pbfi0wfcyxxsnbwgbqh293y73sbkbygh-browsh-1.4.10-bin/bin/browsh
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pbfi0wfcyxxsnbwgbqh293y73sbkbygh-browsh-1.4.10-bin/bin
patching script interpreter paths in /nix/store/pbfi0wfcyxxsnbwgbqh293y73sbkbygh-browsh-1.4.10-bin
checking for references to /build in /nix/store/pbfi0wfcyxxsnbwgbqh293y73sbkbygh-browsh-1.4.10-bin...
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
```
