From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synthv1: 0.9.0 -> 0.9.2
Date: Thu, 23 Aug 2018 22:45:06 +0000
Message-ID: <45517.c415594665@nixpkgs.nixlore.dev>
In-Reply-To: <45517@nixpkgs.nixlore.dev>
References: <45517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45517#issuecomment-415594665
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45517&attempt_id=54e1792e-41a9-4614-8f0f-f0c7fd578aad)

Attempted: synthv1

Partial log (click to expand)
```
shrinking /nix/store/5lv352q9xal5aiyr2qaz18hfhkxwfc0s-synthv1-0.9.2/lib/libsynthv1_ui.so.0.9.2
shrinking /nix/store/5lv352q9xal5aiyr2qaz18hfhkxwfc0s-synthv1-0.9.2/lib/libsynthv1.so.0.9.2
gzipping man pages under /nix/store/5lv352q9xal5aiyr2qaz18hfhkxwfc0s-synthv1-0.9.2/share/man/
/nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip is /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip
stripping (with command /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip and flags -S) in /nix/store/5lv352q9xal5aiyr2qaz18hfhkxwfc0s-synthv1-0.9.2/lib  /nix/store/5lv352q9xal5aiyr2qaz18hfhkxwfc0s-synthv1-0.9.2/bin
patching script interpreter paths in /nix/store/5lv352q9xal5aiyr2qaz18hfhkxwfc0s-synthv1-0.9.2
checking for references to /build in /nix/store/5lv352q9xal5aiyr2qaz18hfhkxwfc0s-synthv1-0.9.2...
postPatchMkspecs
postPatchMkspecs
/nix/store/5lv352q9xal5aiyr2qaz18hfhkxwfc0s-synthv1-0.9.2
```
