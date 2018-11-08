From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncplay: 1.5.5 -> 1.6.0
Date: Thu, 08 Nov 2018 18:29:11 +0000
Message-ID: <49928.c437106289@nixpkgs.nixlore.dev>
In-Reply-To: <49928@nixpkgs.nixlore.dev>
References: <49928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49928#issuecomment-437106289
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49928&attempt_id=456bac89-8cce-44d2-a838-84e7a586c254)

Attempted: syncplay

Partial log (click to expand)
```
chmod 755 /nix/store/zamfk74l1wn144q45k6cxyjz8famdbzv-syncplay-1.6.0/share/applications/syncplay-server.desktop
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zamfk74l1wn144q45k6cxyjz8famdbzv-syncplay-1.6.0
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zamfk74l1wn144q45k6cxyjz8famdbzv-syncplay-1.6.0/lib  /nix/store/zamfk74l1wn144q45k6cxyjz8famdbzv-syncplay-1.6.0/bin
patching script interpreter paths in /nix/store/zamfk74l1wn144q45k6cxyjz8famdbzv-syncplay-1.6.0
checking for references to /build in /nix/store/zamfk74l1wn144q45k6cxyjz8famdbzv-syncplay-1.6.0...
wrapping `/nix/store/zamfk74l1wn144q45k6cxyjz8famdbzv-syncplay-1.6.0/bin/syncplay-server'...
wrapping `/nix/store/zamfk74l1wn144q45k6cxyjz8famdbzv-syncplay-1.6.0/bin/syncplay'...
/nix/store/zamfk74l1wn144q45k6cxyjz8famdbzv-syncplay-1.6.0
```
