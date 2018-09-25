From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdesktop: support opening urls under wayland
Date: Tue, 25 Sep 2018 17:22:37 +0000
Message-ID: <47351.c424429548@nixpkgs.nixlore.dev>
In-Reply-To: <47351@nixpkgs.nixlore.dev>
References: <47351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47351#issuecomment-424429548
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47351&attempt_id=9ab68f37-1e08-4377-8f9c-33fd8c609b00)

The following builds were skipped because they don't evaluate on x86_64-linux: telegram-desktop

Partial log (click to expand)
```
Cannot nix-instantiate `telegram-desktop' because:
error: attribute 'telegram-desktop' in selection path 'telegram-desktop' not found

```
