From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] initial TBS driver
Date: Mon, 23 Apr 2018 22:16:13 +0000
Message-ID: <32049.c383740501@nixpkgs.nixlore.dev>
In-Reply-To: <32049@nixpkgs.nixlore.dev>
References: <32049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32049#issuecomment-383740501
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.32049&attempt_id=206150f6-8d42-4b3c-877a-fd407cac4b91)

The following builds were skipped because they don't evaluate on x86_64-darwin: tbs

Partial log (click to expand)
```
Cannot nix-instantiate `tbs' because:
error: attribute 'tbs' in selection path 'tbs' not found

```
