From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peercoin: init 0.6.2
Date: Sat, 21 Apr 2018 20:54:13 +0000
Message-ID: <26508.c383329210@nixpkgs.nixlore.dev>
In-Reply-To: <26508@nixpkgs.nixlore.dev>
References: <26508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26508#issuecomment-383329210
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.26508&attempt_id=adc5c4d6-be88-4041-b58f-274ea91ef740)

The following builds were skipped because they don't evaluate on x86_64-darwin: peercoin

Partial log (click to expand)
```
Cannot nix-instantiate `peercoin' because:
error: attribute 'peercoin' in selection path 'peercoin' not found

```
