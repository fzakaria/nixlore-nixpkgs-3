From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminology: 1.2.0 -> 1.2.1
Date: Mon, 14 May 2018 23:15:59 +0000
Message-ID: <40524.c388992342@nixpkgs.nixlore.dev>
In-Reply-To: <40524@nixpkgs.nixlore.dev>
References: <40524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40524#issuecomment-388992342
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40524&attempt_id=a4adfaf9-2a54-4070-ad00-ef32d6f60369)

The following builds were skipped because they don't evaluate on aarch64-linux: terminology

Partial log (click to expand)
```
Cannot nix-instantiate `terminology' because:
[31;1merror:[0m attribute 'terminology' in selection path 'terminology' not found

```
