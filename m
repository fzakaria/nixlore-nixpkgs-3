From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdesktop: support opening urls under wayland
Date: Tue, 25 Sep 2018 17:23:00 +0000
Message-ID: <47351.c424429670@nixpkgs.nixlore.dev>
In-Reply-To: <47351@nixpkgs.nixlore.dev>
References: <47351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47351#issuecomment-424429670
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47351&attempt_id=e960b7ee-0e17-44a5-acf2-1c2e40a47bdc)

The following builds were skipped because they don't evaluate on aarch64-linux: telegram-desktop

Partial log (click to expand)
```
Cannot nix-instantiate `telegram-desktop' because:
error: attribute 'telegram-desktop' in selection path 'telegram-desktop' not found

```
