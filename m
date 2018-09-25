From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdesktop: support opening urls under wayland
Date: Tue, 25 Sep 2018 17:22:36 +0000
Message-ID: <47351.c424429540@nixpkgs.nixlore.dev>
In-Reply-To: <47351@nixpkgs.nixlore.dev>
References: <47351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47351#issuecomment-424429540
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47351&attempt_id=05ffa0b1-6b21-4a83-89ba-6be3d871cc1a)

The following builds were skipped because they don't evaluate on x86_64-darwin: telegram-desktop

Partial log (click to expand)
```
Cannot nix-instantiate `telegram-desktop' because:
error: attribute 'telegram-desktop' in selection path 'telegram-desktop' not found

```
