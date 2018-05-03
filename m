From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminology: 1.1.1 -> 1.2.0
Date: Thu, 03 May 2018 12:11:53 +0000
Message-ID: <39898.c386274461@nixpkgs.nixlore.dev>
In-Reply-To: <39898@nixpkgs.nixlore.dev>
References: <39898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39898#issuecomment-386274461
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39898&attempt_id=f8023b54-d228-461a-a88a-ad0dd4107b47)

The following builds were skipped because they don't evaluate on x86_64-darwin: terminology

Partial log (click to expand)
```
Cannot nix-instantiate `terminology' because:
error: attribute 'terminology' in selection path 'terminology' not found

```
