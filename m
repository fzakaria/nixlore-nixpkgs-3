From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra.xf86videodummy: init at 0.3.8
Date: Mon, 01 Oct 2018 19:11:47 +0000
Message-ID: <43562.c426027494@nixpkgs.nixlore.dev>
In-Reply-To: <43562@nixpkgs.nixlore.dev>
References: <43562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43562#issuecomment-426027494
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43562&attempt_id=bcd15a8d-8bd5-4d17-b413-89afd4c9452f)

The following builds were skipped because they don't evaluate on x86_64-darwin: xpra.xf86-video-dummy

Partial log (click to expand)
```
Cannot nix-instantiate `xpra.xf86-video-dummy' because:
error: attribute 'xf86-video-dummy' in selection path 'xpra.xf86-video-dummy' not found

```
