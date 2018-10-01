From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra.xf86videodummy: init at 0.3.8
Date: Mon, 01 Oct 2018 19:11:41 +0000
Message-ID: <43562.c426027462@nixpkgs.nixlore.dev>
In-Reply-To: <43562@nixpkgs.nixlore.dev>
References: <43562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43562#issuecomment-426027462
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43562&attempt_id=61957435-5c89-4790-9353-2b1aa1e3fe21)

The following builds were skipped because they don't evaluate on aarch64-linux: xpra.xf86-video-dummy

Partial log (click to expand)
```
Cannot nix-instantiate `xpra.xf86-video-dummy' because:
error: attribute 'xf86-video-dummy' in selection path 'xpra.xf86-video-dummy' not found

```
